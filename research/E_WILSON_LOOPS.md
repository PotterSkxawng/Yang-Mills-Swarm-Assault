# E_WILSON_LOOPS - Wilson loops, area law, string tension and confinement vs. Smith's defect \(E\)

**Status labels:** `QUOTE`, `PROVED`, `PROVED-CONDITIONAL`, `PROOF SKETCH WITH GAPS`, `NUMERICAL`, `COUNTEREXAMPLE`, `CONJECTURE`.

---

## 0. Verdict at a glance

1. **Short answer.** A *bare* Wilson-loop area law (even with a positive string tension at each coupling) does **not** imply Smith's \(E\). \(E\) controls the full transfer **trace** (all neutral, flux and thermal eigenmodes), while Wilson loops probe specific matrix elements. Conversely, \(E\) **does imply** a sharp bundle of finite-volume confinement statements - twist/vortex suppression, zero-flux gap, electric-flux gap/finite-volume string tension, exponential decay of winding-Wilson-loop correlators, and an explicit finite-volume Wilson-loop area-law *upper bound* via the reflection-positive Kovács-Tomboulis inequality - and, conditional on the Mack-Petkova vortex-condensation theorem, an infinite-volume area law.
2. **Rigorous consequences of \(E\) (SU(2), all \(N\ge K\)).** Put \(f(q)=2\log(1+q)-\log(1+q^2)\) and
   \[
   q_*:=f^{-1}(1/548)=0.000913242517\ldots .
   \]
   Then on the all-\(\ell_0\) transverse torus \(\mathbb T_0\):
   \[
   Q_n-1\le q_*,\qquad r_n(k)\ge \frac{1-q_*}{1+q_*}=0.9981751815\ldots ,
   \]
   \[
   \Delta_0^{(0)}\,\ell_0\ge \log(1/q_*)=6.998509\ldots ,\qquad
   \Delta_{\rm flux}^{(0)}\,\ell_0\ge \log\frac{7}{q_*(1+q_*)}=8.943506\ldots .
   \]
   Here \(\Delta_0\) is the zero-flux (neutral) gap, \(\Delta_{\rm flux}\) is the lowest electric centre-flux energy, and defining \(\sigma_\ell:=\Delta_{\rm flux}/\ell_0\) gives \(\sigma_\ell\ell_0^2\ge 8.9435\) (`PROVED`, §2). The previously quoted \(8.25\) used the weaker \(e^{1/548}-1\) bound; \(8.9435\) is the sharp version using \(f^{-1}\), and the sufficient Smith Lemma 10.82 threshold for the stronger split is \(11.65+\log m\).
3. **Explicit finite-volume area-law bound from \(E\) (`PROVED`, using Kovács-Tomboulis eq. (11)).** For any rectangular spatial Wilson loop \(C\) in a coordinate plane of the 4-torus of side \(\ell_0\), with minimal area \(A_C\),
   \[
   \langle W[C]\rangle \le 2\left(\frac{1-r_n(z)}{2}\right)^{|A_C|/\ell_0^2}
   \le 2\left(\frac{q_*}{1+q_*}\right)^{|A_C|/\ell_0^2}
   =2e^{-6.99942\,|A_C|/\ell_0^2}.
   \]
   For loops with both sides \(\le \ell_0/2\), \(\alpha=|A_C|/\ell_0^2\le 1/4\): e.g. \(\alpha=1/4\) gives \(\langle W\rangle\le 0.348\), \(\alpha=1/2\) gives \(0.0604\), \(\alpha=1\) gives \(0.001825\). The bound is non-trivial for loops whose area is a fixed fraction of the torus; for very small loops (\(\alpha\to0\)) it is weak, and \(E\) does not by itself bound twist free energies of *sub-boxes* (§3.2).
4. **Infinite-volume area law (`PROVED-CONDITIONAL`).** Dyadic doubling (Lemma 10.75) gives \(D_N(h;2^j\ell_0)\le C_*^{-1}q^{2^j}\) with \(q=C_*\delta_0\le3416/3425<1\), hence twist ratios \(r_{2^j n}(z)\to1\) doubly exponentially, i.e. the vortex free energy \(F_v=-\log r\to0\) on all dyadic boxes. This is the vortex-condensation hypothesis of Mack-Petkova (Smith refs. [41,42]), which (as Smith quotes in Remark 10.83) implies the Wilson area law. It is also the hypothesis consumed by the finite-box Kovács-Tomboulis inequality.
5. **Bare area law / string tension does not imply \(E\) (`COUNTEREXAMPLE`).** Exact 2D \(\mathbb Z_2\) gauge and 2D SU(2) heat-kernel gauge both have a rigorous area law with \(\sigma>0\) at every finite coupling (exact in infinite volume / on the plane), yet their 2D defect is a function of \(x=\sigma S^2\) alone and fails \(D\le2/137\) whenever \(x<x_*\simeq5.61\) (weak-coupling/fixed-box limit \(x\to0\) gives \(D\to3\log2=2.0794\gg2/137\) in 2D \(\mathbb Z_2\)). The missing quantitative conditions are a box large in string units and separate control of the neutral/thermal sector. A product of an area-law gauge theory with a neutral high-multiplicity (or massless) sector keeps all Wilson-loop area laws and makes \(D\to\infty\) (explicit table: \(D\approx10.4,36.0,69.2,103.6\) for \(N=1,10,100,1000\) neutral states).
6. **Exact 2D SU(2) toy - how \(E\)'s pieces fit.** With \(x=\sigma S^2\), \(\Delta_{\rm flux}=\sigma S\), \(\Delta_0=(8/3)\sigma S\),
   \[
   Z(x)=\sum_{m\ge0}e^{-x m(m+2)/3},\quad D_2(x)=4\log Z(x)-\log Z(4x),\quad r(x)=\frac{\sum_m(-1)^m e^{-x m(m+2)/3}}{Z(x)}.
   \]
   \(D_2\le2/137\iff x\ge5.61139\); the twist/flux necessary bounds are \(x\ge5.60946\); the zero-flux gap alone only requires \(x\ge2.10355\). Thus the flux/twist sector is the binding constraint and area law by itself fixes nothing until \(x\) is large; \(E\)'s necessary twist/flux bounds are *not* sufficient in general (neutral modes can fill the gap).
7. **2+1D \(\mathbb Z_2\) gauge transfer-matrix test (`NUMERICAL`).** Exact spectra on \(2\times2\) and \(2\times3\) spatial tori confirm: in the confined phase (\(\beta=0.2<\beta_c\simeq0.761\)) single-wrapping flux gaps equal (shortest cycle length)\(\times\sigma\) to \(0.3\)-\(2.5\%\), plaquette area-law ratio \(-\log W(1\!\times\!2)/2=1.600\) vs. \(\sigma=1.618\), twist ratios \(\to1\), \(b_{\rm full}(n=4)\sim10^{-5}\); in the deconfined phase (\(\beta=1.5\)) \(W_{\rm plaq}\to1\) (perimeter law), flux gaps collapse to \(5\times10^{-4}\)-\(1.5\times10^{-2}\), twist ratios \(\to0.001\)-\(0.03\), and \(b_{\rm full}\to\log4=1.386\gg2/137\) while \(b_{\rm zero}\sim10^{-9}\). The naive string identification \(\Delta_{\rm flux}=\sigma L\) holds numerically for one-wrapping sectors (sectors \((1,0),(0,1)\)), but is not a theorem in 4D.
8. **The finite-volume "confinement package" that *does* imply \(E\)** is essentially \(E\) in physics language: on the four transverse tori, a cutoff-uniform gap (zero-flux gap \(+\) electric-flux gap/string tension) **and** a thermal/density-of-states bound at a shorter reference time, with \(\ell_0\) large enough. Smith's U3/U4/S4/S6 give explicit sufficient inequalities. A plausible quantitative confinement input must therefore include (i) a lower bound on \(\Delta_{\rm flux}\), (ii) a lower bound on \(\Delta_0\), and (iii) a multiplicity/thermal bound; area law addresses only a long-distance aspect of (i).
9. **Established strong-coupling area-law theorems do not imply \(E\).** Osterwalder-Seiler (1978), Shen-Zhu-Zhu (2023), Cao-Nissim-Sheffield (2025) (and Göpfert-Mack 1982 in 3D U(1)) hold at fixed lattice spacing / strong bare coupling and give lattice-unit gaps; \(E\) lives at \(\beta_N(h)\ge e^{20}/2\to\infty\) on a fixed physical box. No continuation or scale transfer is proved (the crossover wall of `CROSSOVER_DOSSIER`). Mack-Petkova is the one established theorem pointing *from* E-like vortex input *to* area law, not the reverse.
10. **Bottom line for the lead.** Proving an area-law/string-tension bound in 4D SU(2) would be major progress but, as literally stated, would **not** close \(E\): one would still need its quantitative finite-volume form at scale \(\ell_0\), the zero-flux gap and the thermal trace bound. Proving \(E\) would rigorously give the finite-volume confinement bundle above and (with Mack-Petkova) the area law; the cleanest new rigorous statement here is the explicit \(E\Rightarrow\) Kovács-Tomboulis area-law bound and the \(8.9435/\ell_0\) electric-flux gap bound.

---

## 1. Notation and exact dictionary

### 1.1 Smith's \(E\) and the transfer operator on the spatial torus

Fix SU(2), fundamental representation \(D=2\), odd \(L\), terminal \(h\ge h_F\), admissible side \(\ell_0\in 2M_{\rm B}\mathbb N\), cutoff depth \(N\), spacing \(a=a_N\), \(n=\ell_0/a\), and bare coupling \(\beta=\beta_N(h)\) of Smith's exact-shooting trajectory. Let \(\mathbb T_0\) be the \(a\)-lattice spatial 3-torus of side lengths \((\ell_0,\ell_0,\ell_0)\), \(\mathcal H_{\mathbb T_0}=L^2(X_{\mathbb T_0})\) with normalized Haar measure, \(T\) the normalized positive self-adjoint transfer operator (so \(1\) is its Perron eigenvalue, \(T\Omega=\Omega\)), and \(P_0\) the orthogonal projection onto gauge-invariant functions. All centre twists \(C_k\), \(k\in\mathbb Z(G)^3=\mathbb Z_2^3\), are commuting unitary operators on \(\mathcal H_{\mathbb T_0}\) leaving \(T\) and \(P_0\) invariant (`QUOTE` Smith §4.8). Put
\[
\Pi_e=|\mathbb Z(G)|^{-3}\sum_{k\in\mathbb Z(G)^3}\chi_e(k)\,C_k,\qquad e\in\mathbb Z_2^3,
\]
where \(\chi_e(k)=(-1)^{e\cdot k}\). Then \(\sum_e\Pi_e=1\), and the Hilbert space and \(T\) decompose into electric centre-flux sectors:
\[
\mathcal H_{\mathbb T_0}=\bigoplus_{e\in\mathbb Z_2^3}\mathcal H_e,\qquad T=\bigoplus_e T_e,\qquad
\lambda_{e,0}\ge\lambda_{e,1}\ge\cdots\ge0 ,
\]
with \(\lambda_{0,0}=1\), \(0\le\lambda_{e,j}\le1\). Let \(A:=T^nP_0\). Its eigenvalues are \(1\) and \(\lambda_{e,j}^n\) (\(e,j\) not \((0,0)\)). Define, for integer \(t\ge1\),
\[
\theta_0(t):=\sum_{j\ge1}\lambda_{0,j}^t,\qquad
\theta_e(t):=\sum_{j\ge0}\lambda_{e,j}^t\quad(e\ne0),\qquad
\theta_{\rm flux}(t):=\sum_{e\ne0}\theta_e(t),\qquad
\theta_{\rm tot}(t):=\theta_0(t)+\theta_{\rm flux}(t).
\]
Then \(\operatorname{Tr}(T^tP_0)=1+\theta_{\rm tot}(t)\), and for the \(i=0\) bracket of Smith's telescoping identity (Prop. 4.36)
\[
b_0(n)=2\log(1+\theta_{\rm tot}(n))-\log\bigl(1+\theta_{\rm tot}(2n)\bigr)\ge0,
\qquad
D_N(h;\ell_0)=\sum_{i=0}^3 2^{3-i}b_i(n)\ge0 .
\]
The electric-flux partition ratio and twist ratios are
\[
Q_n:=\frac{1+\theta_{\rm tot}(n)}{1+\theta_0(n)}
   =1+\frac{\theta_{\rm flux}(n)}{1+\theta_0(n)}\ \ge1,
\tag{1.1}
\]
\[
r_n(k):=\frac{\operatorname{Tr}(C_kT^nP_0)}{\operatorname{Tr}(T^nP_0)}
=1-\frac{2}{1+\theta_{\rm tot}(n)}
   \sum_{\substack{e\in\mathbb Z_2^3\\ \chi_e(k)=-1}}\theta_e(n)\ \in(0,1].
\tag{1.2}
\]
Here \(r_n(k)\) is the ratio of the twisted to untwisted torus partition function; for \(k\) of order two it is the expectation of the centre-vortex ('t Hooft) sheet operator through the box (`QUOTE` Smith Prop. 4.36, Remark 10.83, Lemma 10.85). By hypercubic symmetry of the isotropic torus, the twist ratios for all planes carrying the same centre element are equal (`QUOTE` Remark 10.83). Finally, define the zero-flux gap \(\Delta_0\) and electric-flux gap \(\Delta_{\rm flux}\) on the spatial torus \(\mathbb T_0\) by
\[
\Delta_0:=-\frac1a\log\lambda_{0,1},\qquad
\Delta_{\rm flux}:=\min_{e\ne0}\left(-\frac1a\log\lambda_{e,0}\right)
\]
(the physical energies of the lightest neutral excitation and of the lightest nonzero electric centre-flux state). The corresponding finite-volume string tension is
\[
\sigma_\ell:=\frac{\Delta_{\rm flux}}{\ell_0},
\tag{1.3}
\]
so that \(\Delta_{\rm flux}=\sigma_\ell\ell_0\) is the energy of a flux string wrapping a spatial cycle of length \(\ell_0\).

### 1.2 Wilson-loop, area-law and confinement observables

On the finite 4-torus \(T^4_{\ell_0}\) at coupling \(\beta=\beta_N(h)\):

- **Rectangular Wilson loop.** For a rectangle \(C\) in a coordinate plane with sides \(R,T\) (minimal enclosed area \(A_C=RT\) when the loop does not wrap), \(W[C]:=\langle \frac12\operatorname{Re}\operatorname{tr}U[C]\rangle\). The infinite-volume area law means \(-\log W[C]\ge\sigma_W A_C+o(A_C)\) (or \(W[C]\le e^{-\sigma_W A_C+C(R+T)}\) allowing perimeter terms); the Creutz ratio \(\chi(I,J)=-\log[W(I,J)W(I-1,J-1)/(W(I,J-1)W(I-1,J))]\to\sigma_W\).
- **Winding ('Polyakov-type') spatial Wilson loop.** A closed spatial loop \(\gamma\) in a time slice wrapping a nontrivial cycle; its homology \(h_\gamma\in\mathbb Z_2^3\setminus\{0\}\). In the cycle/character basis of Smith Lemma 10.85, \(W_\gamma\) multiplies by the cycle \(\gamma\), i.e. shifts the electric flux sector by \(h_\gamma\). On a centre-symmetric torus its one-point expectation vanishes (`PROVED`, §3.1).
- **Vortex/'t Hooft free energy.** \(F_v(k):=-\log r_n(k)\) (vortex sheet), and for the order-two twist \(z=-1\) the dual electric free energy \(F_{\rm el}:=-\log\bigl((1-r_n(z))/2\bigr)\) of Kovács-Tomboulis (`QUOTE` below).
- **Static potential / Wilson string tension.** \(V(R):=-\lim_{T\to\infty}T^{-1}\log W(R,T)\), \(\sigma_W:=\lim_{R\to\infty}V(R)/R\). Note the logical distinction: \(V(R)\) lives in the sector with two external fundamental charges (open Wilson line endpoints); \(\Delta_{\rm flux}\) lives in the no-charge sector with a wrapping electric flux loop. Both equal \(\sigma\times\)length in a confining string picture, but no general theorem identifies them.
- **Finite-volume area-law bound.** For loops of fractional area \(\alpha=A_C/\ell_0^2=O(1)\) on the torus, we write \(W_{\rm box}(\alpha)\) for the Kovács-Tomboulis upper bound derived in §3.2.

**Exact Wilson-loop representation of the transfer trace (`QUOTE`/`PROVED`, Smith Lemmas 10.84-10.85).** Smith's Gram form of the electric kernel gives, for SU(2),
\[
\frac{K(U,U')}{K(e,e)}=\mathbb E_{P_\beta}\bigl[W_D(U)W_D(U')\bigr],
\]
where \(W_D(U)=\prod_l\frac12\operatorname{tr}U(\gamma_l)\) is a product of fundamental Wilson-loop traces along the closed wires of a wire diagram \(D\), and \(P_\beta\) is a probability law. Consequently
\[
\operatorname{Tr}(T^\tau P_0)=\Big(\frac{K(e,e)Z_T}{\lambda_1}\Big)^\tau
\sum_{D_0,\dots,D_{\tau-1}}\prod_{t=0}^{\tau-1}P_\beta(D_t)\,
\bigl\langle W_{D_{t-1}}W_{D_t}\bigr\rangle_T,
\]
where \(\langle\cdot\rangle_T\) is the 3D Wilson measure on the slice at the same \(\beta\), and the electric centre flux is the winding parity of the wire diagram; the chain splits by the eight parity classes, with \(r_\tau(k)\) the signed sum over classes. This is the exact dictionary: the trace counts *all* multi-wire Wilson-loop correlators, not a single Wilson loop; this is why individual area-law bounds do not automatically bound \(D\).

---

## 2. Sharp flux/gap consequences of \(E\)

### 2.1 The purity-flux lemma

**Lemma 2.1 (`PROVED`).** Let \(A\) be a positive trace-class operator commuting with an orthogonal projection \(\Pi_0\) (here \(\Pi_0=\Pi_{e=0}\)), with \(\operatorname{Tr}(\Pi_0 A)=a\ge1\) (vacuum included), \(\operatorname{Tr}((1-\Pi_0)A)=c\ge0\), \(q:=c/a=Q-1\), and \(\theta_{\rm tot}=\operatorname{Tr}A-1\). Then
\[
b:=2\log\operatorname{Tr}A-\log\operatorname{Tr}A^2\ \ge\ f(q):=2\log(1+q)-\log(1+q^2),
\tag{2.1}
\]
and for \(0\le b\le1/548<1\), both \(q\) and \(\theta_{\rm tot}\) are at most
\[
q_*:=f^{-1}(1/548)=0.000913242517156\ldots .
\tag{2.2}
\]
In particular, if \(A=T^nP_0\) on the all-\(\ell_0\) torus and \(D_N(h;\ell_0)\le2/137\), then
\[
\theta_0(n)\le\theta_{\rm tot}(n)\le q_*,\qquad
Q_n-1\le q_*,\qquad
\frac{\theta_{\rm flux}(n)}{1+\theta_0(n)}\le q_*,
\tag{2.3}
\]
and for every \(k\ne0\)
\[
r_n(k)\ge\frac{1-q_*}{1+q_*}=0.998175181467\ldots ;
\qquad
\frac{1-r_n(k)}{2}\le\frac{q_*}{1+q_*}=0.000912409.
\tag{2.4}
\]
(For the order-two twist \(z\) used below, \(e^{-F_{\rm el}}:=(1-r_n(z))/2\le q_*/(1+q_*)\).)

**Proof.** Since \(A\) is block diagonal in \(\Pi_0\) and \(1-\Pi_0\), Cauchy-Schwarz gives
\(\operatorname{Tr}A^2\le a^2+c^2\), hence
\(b\ge2\log(a+c)-\log(a^2+c^2)=2\log(a(1+q))-\log(a^2(1+q^2))=f(q)\).
For the total trace, write \(A\) with eigenvalues \(a_0=1,a_j\in[0,1]\); then \(\operatorname{Tr}A^2=1+\sum a_j^2\le1+\theta_{\rm tot}^2\), so for \(\theta_{\rm tot}\le1\), \(b\ge2\log(1+\theta_{\rm tot})-\log(1+\theta_{\rm tot}^2)=f(\theta_{\rm tot})\); if \(\theta_{\rm tot}>1\), \(b\ge2\log(1+\theta_{\rm tot})-\log(1+\theta_{\rm tot})>0.69>1/548\), contradiction. Since \(f\) is strictly increasing on \([0,1]\), (2.2) follows; \(\theta_0\le\theta_{\rm tot}\) and \(q=c/a\le c\le\theta_{\rm tot}\) give (2.3). For (2.4), use (1.2): \(c_k:=\sum_{e:\chi_e(k)=-1}\theta_e(n)\le\theta_{\rm flux}(n)\), so
\((1-r_n(k))/2=c_k/(1+\theta_{\rm tot})\le\theta_{\rm flux}/(1+\theta_{\rm tot})\le q_*/(1+q_*)\). Also \((1-q_*)/(1+q_*)=\sqrt{2e^{-1/548}-1}\) exactly, recovering Smith Cor. 4.37, because \(e^{-f(q)}=(1+q^2)/(1+q)^2\). \(\square\)

Note that \(q_*\) is sharper than the \(e^{1/548}-1=0.00182648\) obtained from \(b\ge\log(1+\theta)\); the factor is asymptotically 2 (E_TOYS §1.3, E_SPECTRAL_TOYS §2.2). The four brackets \(i=0,1,2,3\) have weights \(w=(8,4,2,1)\), so on the four transverse tori the corresponding constants are \(q_i:=f^{-1}(2/(137w_i))\):

| \(i\) | torus sides | \(w_i\) | \(q_i\) | twist bound \((1-q_i)/(1+q_i)\) | zero-flux gap \(\ell_0\Delta_0^{(i)}\ge\log(1/q_i)\) | flux gap \(\ell_0\Delta_{\rm flux}^{(i)}\ge\log\frac{7}{q_i(1+q_i)}\) |
|---:|---|---:|---:|---:|---:|---:|
| 0 | \((\ell_0,\ell_0,\ell_0)\) | 8 | 0.000913243 | 0.99817518 | 6.99851 | 8.94351 |
| 1 | \((2\ell_0,\ell_0,\ell_0)\) | 4 | 0.001828158 | 0.99635036 | 6.30445 | 8.24853 |
| 2 | \((2\ell_0,2\ell_0,\ell_0)\) | 2 | 0.003663036 | 0.99270066 | 5.60946 | 7.55172 |
| 3 | \((2\ell_0,2\ell_0,2\ell_0)\) | 1 | 0.007353207 | 0.98540094 | 4.91262 | 6.85120 |

`PROVED-CONDITIONAL` on \(E\); the \(i=0\) column is the all-\(\ell_0\) torus. For comparison, Smith's printed sufficient split threshold is \(11.65+\log m\) for \(\ell_0\Delta E\) (Lemma 10.82 with \(\eta\le1/16440\)); the table gives the *necessary* sharp bound from \(E\) alone.

### 2.2 E implies zero-flux and electric-flux gaps

**Theorem 2.2 (`PROVED`).** Assume \(E\) holds at admissible \(\ell_0\) for all \(N\ge K\). On the all-\(\ell_0\) torus \(\mathbb T_0\), with \(n=\ell_0/a\):
\[
\Delta_0\ge\frac{1}{\ell_0}\log\frac1{q_*}=\frac{6.998509\ldots}{\ell_0},
\qquad
\Delta_{\rm flux}\ge\frac{1}{\ell_0}\log\frac{7}{q_*(1+q_*)}=\frac{8.943506\ldots}{\ell_0}.
\tag{2.5}
\]
Equivalently, for \(\sigma_\ell=\Delta_{\rm flux}/\ell_0\),
\[
\sigma_\ell\,\ell_0^2\ge8.943506\ldots .
\tag{2.6}
\]
If the lowest nonzero flux energy \(\Delta_{\rm flux}\) is achieved with degeneracy \(m\) (or the relevant sector trace multiplicity is \(m\)), the \(7\) is replaced by \(m\); no multiplicity assumption is needed for (2.5).

**Proof.** By (2.3), \(\theta_0(n)\le q_*\). Since \(\theta_0(n)=\sum_{j\ge1}\lambda_{0,j}^n\ge\lambda_{0,1}^n=e^{-n a\Delta_0}=e^{-\ell_0\Delta_0}\), the first inequality follows. For flux: \(\theta_{\rm flux}(n)=\sum_{e\ne0}\sum_j\lambda_{e,j}^n\ge\sum_{e\ne0}\lambda_{e,0}^n\ge7e^{-\ell_0\Delta_{\rm flux}}\). On the other hand \(\theta_{\rm flux}=q_n(1+\theta_0)\le q_*(1+q_*)\). Taking logs gives the second inequality. \(\square\)

For the transverse tori \(\mathbb T_i\), replace \(q_*\) by \(q_i\) from the table in §2.1 (each \(\mathbb T_i\) still has seven nonzero flux sectors) (`PROVED`).

**Physical reading.** A nonzero electric centre-flux state on \(T^3\) is a colour-electric flux tube wrapping a spatial cycle; \(\Delta_{\rm flux}\) is its lowest energy. In a confining string picture \(\Delta_{\rm flux}=\sigma\ell_0\), so (2.6) is \(\sigma\ell_0^2\ge8.94\), i.e. a box of about three string lengths (Smith's Remark 10.83 gives the sufficient reading \(\sigma\ell_0^2\gtrsim12\)). At finite volume, \(\sigma_\ell\) is a well-defined rigorous quantity without invoking the string picture. The zero-flux gap \(\Delta_0\) is the lightest neutral (glueball) excitation on the torus.

### 2.3 Falsification tests from twist/flux data

**Proposition 2.3 (`PROVED`, contrapositives of Lemma 2.1 and Smith Cor. 4.37).** On any admissible box of side \(S\) at cutoff \(N\):
- if \(Q_n-1>f^{-1}(1/548)=q_*\), then \(b_0>1/548\) and \(D_N(h;S)\ge8b_0>2/137\);
- if \(|\mathbb Z|^{-3}\sum_k r_n(k)^2<e^{-1/548}\) (SU(2): \(\sum_{k}r_n(k)^2<8e^{-1/548}=7.985415\)), then \(D>2/137\);
- if \(r_n(k)\le0.99\) for some order-two centre twist \(k\), then \(D\ge8\log(2/(1+0.99^2))=0.0799986>2/137\).

Thus measured twist ratios or flux weights can *refute* \(E\) on a box, but ratios near 1 cannot *prove* \(E\): neutral excited states (and multiplicity at fixed gap) are invisible to twists (`COUNTEREXAMPLE` B3/E_ROUTES; 2D SU(2) threshold window in §4.1.2).

---

## 3. Rigorous Wilson-loop consequences of \(E\)

### 3.1 Winding Wilson loops and the electric-flux gap

Let \(\gamma\) be a closed spatial loop in a time slice of \(\mathbb T_0\) with nontrivial homology \(h_\gamma\in\mathbb Z_2^3\setminus\{0\}\), and let \(W_\gamma\) be the corresponding fundamental Wilson loop operator on \(\mathcal H_{\mathbb T_0}\). In the electric-flux decomposition, \(W_\gamma\) maps sector \(e\) to \(e+h_\gamma\). In particular \(W_\gamma\Omega\in\mathcal H_{h_\gamma}\) has zero projection on \(\Omega\), and all states in \(\mathcal H_{h_\gamma}\) have energy \(\ge\Delta_{\rm flux}\). With \(H=-a^{-1}\log T\ge0\), set \(W_\gamma(t):=e^{tH}W_\gamma e^{-tH}\). Then:

**Theorem 3.1 (`PROVED`).** On \(\mathbb T_0\),
1. \(\langle W_\gamma\rangle_{\rm thermal}:=\operatorname{Tr}(W_\gamma T^nP_0)/\operatorname{Tr}(T^nP_0)=0\) exactly (block-diagonality of \(T^nP_0\) and sector shift).
2. For all \(t\ge0\),
\[
0\le \langle\Omega|W_\gamma(t)^*W_\gamma(0)|\Omega\rangle
=\sum_{\substack{e=h_\gamma\\ j\ge0}} e^{-t E_{h_\gamma,j}}
   \bigl|\langle e,j|W_\gamma|\Omega\rangle\bigr|^2
\le e^{-t\Delta_{\rm flux}}\|W_\gamma\Omega\|^2\le e^{-8.943506\,t/\ell_0}.
\tag{3.1}
\]
3. At finite inverse temperature \(\ell_0\) on the torus, the two-point function of \(W_\gamma\) at separation \(0<t<n\) obeys
   \[
   \langle W_\gamma(t)^*W_\gamma(0)\rangle_{\rm th}
   \le \frac{e^{-t\Delta_{\rm flux}}\bigl(1+\theta_0(n-t)\bigr)
          +e^{-(n-t)\Delta_{\rm flux}}\bigl(1+\theta_0(t)\bigr)}
          {1+\theta_{\rm tot}(n)} .
   \]
   The numerator factor \(1+\theta_0(n-t)\) requires a shorter-time thermal bound (Smith U3/S4) to reduce to \(1+O(q_*)\), so we state (3.1) as the zero-temperature/vacuum statement on the spatial torus.
4. If one defines the electric-flux energy on \(\mathbb T_i\) analogously, the same vacuum bounds hold with \(\Delta_{\rm flux}^{(i)}\) and the table of §2.1.
**Proof.** (1) \(\operatorname{Tr}(W_\gamma T^nP_0)=\sum_e\operatorname{Tr}_{\mathcal H_e}(W_\gamma T_e^nP_0)\), and \(W_\gamma\) maps \(\mathcal H_e\to\mathcal H_{e+h_\gamma}\); each term vanishes. (2) Expand in the eigenbasis of \(H\) in sector \(h_\gamma\); \(E_{h_\gamma,j}\ge\Delta_{\rm flux}\) and \(|W_\gamma|\le1\) gives the bound. (3) Insert the energy eigenbasis in the two energy intervals of lengths \(t\) and \(n-t\). Matrix elements of \(W_\gamma\) connect the zero-flux sector to the \(h_\gamma\) sector; for a pair \(a\in0,b\in h_\gamma\) the weights are \(e^{-tE_b}e^{-(n-t)E_a}\le e^{-t\Delta_{\rm flux}}e^{-(n-t)E_a}\), and summing over \(b\) gives \(\langle a|W_\gamma^2|a\rangle\le1\); summing over \(a\) gives \(1+\theta_0(n-t)\). The other pairing gives the second term. Divide by \(1+\theta_{\rm tot}(n)\). \(\square\)

**Remark 3.1a (what this is and is not).** The operator \(W_\gamma\) creates a wrapping electric flux tube (a confining string around the spatial torus); (3.1) is a rigorous temporal decay/perimeter-law statement for such winding Wilson loops with rate \(\Delta_{\rm flux}\), hence a rigorous *lower bound on the flux-tube energy*. It does **not** directly bound the static potential \(V(R)\) between external fundamental charges (an open Wilson line / charged sector), nor the Creutz ratio or \(\sigma_W\): relating \(\Delta_{\rm flux}\) to \(\sigma_W\) requires the string-picture identification \(\Delta_{\rm flux}=\sigma_W\ell_0(1+o(1))\), which is exact in 2D (§4.1.2), numerically very good for single-wrapping sectors in 2+1D \(\mathbb Z_2\) (§4.1.4), and open in 4D SU(2).

### 3.2 Explicit finite-volume area-law bound via Kovács-Tomboulis

The following reflection-positivity inequality is proved in Kovács-Tomboulis, arXiv:hep-lat/0108017, eq. (11) (using the Tomboulis-Yaffe inequality; see also hep-lat/0002004):

> **QUOTE (Kovács-Tomboulis 2001/2002, eq. (11)).** For a hypercubic lattice of length \(L_\mu\) in spacetime directions \(\mu=1,\dots,d\), SU(2) Wilson action with periodic b.c., and a rectangular Wilson loop \(C\) in the \([12]\)-plane, with \(W[C]=\langle\frac12\operatorname{tr}U[C]\rangle\),
> \[
> \langle W[C]\rangle\le 2\bigl(\exp(-F_{\rm el})\bigr)^{|A_C|/|A_{12}|},
> \qquad
> e^{-F_{\rm el}}=\Big\langle\frac12\bigl(1-\mathcal O[\mathcal V_{\mu\nu}]\bigr)\Big\rangle,
> \]
> where \(|A_C|\) is the minimal area bounded by \(C\), \(|A_{12}|=L_1L_2\), and \(\mathcal O[\mathcal V_{\mu\nu}]\) flips the sign of the coupling on a coclosed set of plaquettes winding around the periodic lattice in the directions perpendicular to \(\mu\nu\), i.e. its expectation is the twist/vortex ratio \(r\); \(F_{\rm el}\) is the dual colour-electric free energy.

On the isotropic 4-torus of side \(\ell_0\) at cutoff \(N\), hypercubic symmetry identifies \(\langle\mathcal O[\mathcal V]\rangle\) with Smith's \(r_n(z)\) for the order-two centre element \(z=-1\) (`QUOTE` Smith Remark 10.83). Thus \(e^{-F_{\rm el}}=(1-r_n(z))/2\), and combining with (2.4) gives:

**Theorem 3.2 (`PROVED`, conditional only on the quoted Kovács-Tomboulis inequality).** Under \(E\), for every rectangular Wilson loop \(C\) in a coordinate plane of the 4-torus of side \(\ell_0\), with minimal area \(A_C\),
\[
\langle W[C]\rangle
\le 2\left(\frac{1-r_n(z)}{2}\right)^{|A_C|/\ell_0^2}
\le 2\left(\frac{q_*}{1+q_*}\right)^{|A_C|/\ell_0^2}
=2\exp\!\left(-6.999422\,\frac{|A_C|}{\ell_0^2}\right).
\tag{3.2}
\]
For loops that fit without wrapping with sides \(R,T\le\ell_0/2\), \(|A_C|=RT\) and \(\alpha=RT/\ell_0^2\le1/4\). Numerical values of the bound:

| fractional area \(\alpha=|A_C|/\ell_0^2\) | 0.10 | 0.25 | 0.50 | 0.75 | 1.00 |
|---:|---:|---:|---:|---:|---:|
| upper bound on \(\langle W[C]\rangle\) | 0.9932 | 0.3476 | 0.0604 | 0.0105 | 0.001825 |

**Limits and remarks.**
(i) The bound is a rigorous *finite-volume area-law* bound at fractional area \(\alpha\); it is weak for tiny loops (\(\alpha\to0\)) and strong for loops spanning a finite fraction of the torus.
(ii) It does not extend directly to a fixed small loop inside a much larger torus: the twist operator used is global, and the exponent is \(|A_C|/|A_{12}|\). To get fixed-loop area law in the thermodynamic limit one needs twist/vortex free energies for *sub-boxes* of the size of the loop (Mack-Petkova vortex containers), which \(E\) does not supply on sub-boxes.
(iii) On the dyadic tori of side \(2^j\ell_0\), \(E\) gives \(r_{2^j n}(z)\to1\) doubly exponentially, so (3.2) becomes \(2((1-r_{2^j n})/2)^\alpha\to0\) for any fixed \(\alpha>0\); this is a scale-by-scale finite-volume area law on loops scaling with the dyadic box.
(iv) For 2D SU(2) heat-kernel theory the analogous bound is essentially saturated: \((1-r)/2\approx e^{-x}\) and \(-\log((1-r)/2)\approx x=\sigma S^2\), matching the exact area law \(e^{-\sigma A_C}\) (§4.1.2).

### 3.3 Contractible Wilson loops: thermal-ground-state closeness and connected correlators

Let \(\eta\) be a closed spatial loop of trivial homology (a contractible loop on the spatial 3-torus), and \(W_\eta\) the corresponding spatial Wilson loop operator on a time slice of \(\mathbb T_0\). It preserves every electric-flux sector and has \(|W_\eta|\le1\). Let \(w_0:=\langle\Omega|W_\eta|\Omega\rangle\) be its ground-state expectation on the torus (the finite-volume zero-temperature Wilson loop). For the thermal state at inverse temperature \(\ell_0\) (time \(n\)),

**Theorem 3.3 (`PROVED`).** Under \(E\),
1. **Thermal vs. ground-state expectation:**
   \[
   \bigl|\langle W_\eta\rangle_{\rm thermal}-w_0\bigr|
   =\frac{\bigl|\sum_{j\ge1}e^{-\ell_0 E_j}(w_j-w_0)\bigr|}{1+\theta_{\rm tot}(n)}
   \le\frac{2\theta_{\rm tot}(n)}{1+\theta_{\rm tot}(n)}
   \le\frac{2q_*}{1+q_*}=0.001824819\ldots .
   \tag{3.3}
   \]
   Hence every spatial contractible Wilson-loop thermal expectation on the 4-torus box is within \(0.19\%\) of its ground-state (zero-temperature) value on the spatial torus.
2. **Connected vacuum two-point function:** for the ground state \(\Omega\) on the spatial torus and \(t\ge0\),
   \[
   0\le \langle\Omega|W_\eta(t)W_\eta(0)|\Omega\rangle-w_0^2
   =\sum_{j\ge1}e^{-tE_{0,j}}\bigl|\langle 0,j|W_\eta|\Omega\rangle\bigr|^2
   \le e^{-t\Delta_0}\operatorname{Var}_\Omega(W_\eta)
   \le e^{-6.998509\,t/\ell_0}.
   \tag{3.4}
   \]
3. The finite-\(n\) thermal connected correlator carries the same spectral factor; its vacuum term decays as (3.4), while the remaining thermal terms are controlled by the shorter-time trace \(\theta_{\rm tot}(t)\) and require the thermal input of FVC to be bounded by \(O(q_*)\). In the zero-temperature/vacuum state on the spatial torus, (3.4) is unconditional under \(E\).

**Proof.** (1) In the eigenbasis \(|e,j\rangle\) of \(T\), \(w_{e,j}:=\langle e,j|W_\eta|e,j\rangle\) satisfies \(|w_{e,j}|\le1\). Then \(\langle W_\eta\rangle_{\rm thermal}=[w_0+\sum_{(e,j)\ne(0,0)}e^{-\ell_0E_{e,j}}w_{e,j}]/[1+\theta_{\rm tot}]\), and \(|w_{e,j}-w_0|\le2\); sum the excited weights \(\theta_{\rm tot}\). (2) Insert the neutral-sector eigenbasis; \(W_\eta\) preserves the zero-flux sector, so all intermediate states are neutral excitations of energy \(\ge\Delta_0\); the sum of squared matrix elements equals \(\operatorname{Var}_\Omega(W_\eta)\le\|W_\eta\Omega\|^2\le1\). \(\square\)

Thus the zero-flux gap \(\Delta_0\) is the mass controlling **connected Wilson-loop fluctuations** (perimeter-law fluctuations), while \(\Delta_{\rm flux}\) controls **winding-loop decay / the confining flux tube**. Both are needed by \(E\).

### 3.4 Dyadic doubling and the infinite-volume area law (`PROVED-CONDITIONAL` on Mack-Petkova)

**Theorem 3.4.** Assume \(E\) at admissible \(\ell_0\) with constant \(K\), and let \(q_{\rm dy}:=C_*\sup_{N\ge K}D_N(h;\ell_0)\le3416/3425<1\), \(C_*:=1708/25\). Then for all \(N\ge K\) and \(j\ge0\):
\[
\delta_j:=D_N(h;2^j\ell_0)\le C_*^{-1}q_{\rm dy}^{2^j},\qquad
1-r_{2^j n}(z)\le \frac{\delta_j}{8}+O(\delta_j^2)\to0
\tag{3.5}
\]
for every order-two centre element \(z\) (and all \(k\in\mathbb Z_2^3\) via the mean-square bound). Hence the vortex free energies \(F_v(2^j\ell_0;k)=-\log r_{2^j n}(k)\to0\) doubly exponentially in \(j\), uniformly in \(N\ge K\). By Smith's Remark 10.83 (`QUOTE`):

> “a centre-vortex sheet through the box costs free energy at most \(10^{-4}\). This is the vortex-condensation condition of Mack and Petkova [41, 42], who proved that it implies the area law and verified it at strong coupling … Together with Lemma 10.80, the seed is therefore exactly: on one box of side \(\ell_0\), electric centre flux costs \(\ell_0\Delta E\gtrsim12\) and the zero-flux sector has a gap, uniformly in the cutoff; in the confining reading \(\Delta E=\sigma\ell_0\) this is \(\sigma\ell_0^2\gtrsim12\), a box of about three string lengths.”

Therefore, **conditional on the Mack-Petkova theorem (Annals Phys. 125 (1980) 117) and on passing from the dyadic sequence to the thermodynamic limit**, \(E\) implies the Wilson area law \(W(R,T)\le\exp(-\sigma_W RT+o(RT))\) with some \(\sigma_W>0\). This is one-way: the Mack-Petkova inequality upper-bounds Wilson loops in terms of vortex free energies; it does not deduce vortex condensation from an area law. The finite-box quantitative version of the same mechanism is Theorem 3.2 above (Kovács-Tomboulis).

Independently of Mack-Petkova, \(E\) already implies (Smith Lemma 10.75/Prop. 10.76/Thm 1.2) a uniform physical gap and exponential clustering of local gauge-invariant fields. Exponential clustering alone would not imply an area law (a gapped deconfined/Higgs phase can have perimeter law), which is why the twist/vortex part of \(E\) is essential.

### 3.5 What \(E\) does not say about Wilson loops

**Proposition 3.5 (`PROVED`/`OPEN` as noted).**
1. \(E\) gives a **lower** bound on the finite-volume string tension \(\sigma_\ell\ell_0^2\ge8.9435\), not an upper bound; arbitrarily large \(\sigma\) satisfies \(E\) more easily (flux weights even smaller). Hence \(E\) is not equivalent to a specific value of \(\sigma\).
2. \(E\) does not, by itself, bound the static potential \(V(R)\) for \(R\ll\ell_0\) or the Creutz ratio \(\chi(I,J)\) at sub-box scales; relating \(\Delta_{\rm flux}\) to \(\sigma_W\) is the string-picture input \(\Delta_{\rm flux}=\sigma_W\ell_0(1+o(1))\), proved only in 2D and numerically good in 3D \(\mathbb Z_2\).
3. \(E\) does not bound the multiplicity of neutral or flux states independently of the gap; the thermal trace \(\theta_{\rm tot}(t_{\rm ref})\) at a *shorter* reference time is a separate input in Smith U3/S4 (E supplies it at time \(t=\ell_0\) and, via dyadic doubling, on larger boxes; not at sub-box times).
4. \(E\) does not provide twist ratios on sub-volumes of side \(<\ell_0\), so it does not directly give a vortex-container proof of infinite-volume area law for fixed loops; that requires the full Mack-Petkova container theorem or new sub-volume information.

---

## 4. Can a confinement / area-law input imply \(E\)?

### 4.1 Bare area law and string tension: no

**Structural reason.** \(D_N=\sum_i w_i b_i\) is a sum of Rényi-2 purity defects of the full transfer operator \(T_i^nP_{0,i}\), i.e. it counts **all** excited eigenmodes (neutral, flux, multiparticle, thermal). A Wilson-loop area-law statement constrains one matrix element (or a family of matrix elements) in a charged/string sector. It does not control:
(a) the neutral glueball density of states/multiplicity at fixed gap;
(b) the exact centre-flux splitting on a finite torus (topological degeneracy can survive area law at finite coupling);
(c) the box size relative to the correlation length/string scale.
Explicit counterexamples follow.

#### 4.1.1 Exact 2D \(\mathbb Z_2\) gauge (`COUNTEREXAMPLE`)

On an \(n\times n\) periodic lattice with weight \(\exp(\beta\sum_p U_p)\), \(U_p=\pm1\), the exact partition function is
\[
Z_n^{(2\mathbb Z_2)}(\beta)=(4\cosh\beta)^{n^2}\bigl[1+(\tanh\beta)^{n^2}\bigr],
\]
and for a rectangular loop \(C\) of area \(A\), in infinite volume (or on the torus far from wrapping) the exact area law
\[
\langle W[C]\rangle=(\tanh\beta)^A=e^{-\sigma A},\qquad \sigma(\beta)=-\log\tanh\beta>0
\]
holds for every finite \(\beta>0\). (Finite-torus plaquette expectation: \((\tanh\beta+(\tanh\beta)^{n^2-1})/(1+(\tanh\beta)^{n^2})\); brute-force \(n=2\) checks in `wilson_checks.py` match the formula to \(<10^{-15}\).) The torus defect is
\[
D_n^{(2\mathbb Z_2)}=4\log\bigl(1+t^{n^2}\bigr)-\log\bigl(1+t^{4n^2}\bigr),
\qquad t=\tanh\beta=e^{-\sigma},
\]
which depends only on \(x:=\sigma n^2\):
\[
D(x)=4\log(1+e^{-x})-\log(1+e^{-4x}),\qquad
D\le\frac{2}{137}\iff x\ge x_*=5.6113027\ldots .
\]
Consequences:
- For every fixed \(\beta>0\), \(x=\sigma n^2\to\infty\) as \(n\to\infty\) and \(D\to0\); the model passes an E-like bound at large boxes.
- For fixed box \(n\) and weak coupling \(\beta\to\infty\) (\(\sigma\to0\), \(x\to0\)), the two electric-flux/topological sectors become degenerate and \(D\to3\log2=2.07944\gg2/137\), while the exact area law holds at every finite \(\beta\). The twist ratio is \(r=(1-t^{n^2})/(1+t^{n^2})=(1-e^{-x})/(1+e^{-x})=\tanh(x/2)\to0\), i.e. centre-flux suppression fails.
- Thus a qualitative area law with \(\sigma(\beta)>0\) at each coupling does **not** imply \(E\); one needs the quantitative scale condition \(\sigma\ell_0^2\ge5.61\) (in 2D) and control of topological sectors. This is the cleanest exact counterexample to “area law \(\Rightarrow E\)”.

#### 4.1.2 Exact 2D SU(2) heat-kernel gauge (`PROVED` formulas / `NUMERICAL` roots)

On a spatial circle of length \(S\) with heat-kernel 2D Yang-Mills action, the gauge-invariant Hilbert space is class functions; irreps are spins \(j=m/2\), \(m=0,1,2,\dots\), with energies \(E_m=(g_2^2S/2)j(j+1)\). Define
\[
x:=\sigma S^2=\frac{g_2^2S^2}{2}C_2(\tfrac12)=\frac{3g_2^2S^2}{8}.
\]
Then:
- Fundamental Wilson loop in the plane/sphere obeys the exact area law \(\langle W_{\rm fund}(C)\rangle=e^{-\sigma A_C}\), \(\sigma=\frac38 g_2^2\) (`PROVED` by the heat-kernel disk formula).
- Torus partition function and defect:
  \[
  Z(x)=\sum_{m\ge0}e^{-x m(m+2)/3},\qquad
  D_2(x)=4\log Z(x)-\log Z(4x).
  \]
- Electric flux sectors correspond to \(m\) even (trivial centre, zero flux) and \(m\) odd (nontrivial centre flux; one nontrivial sector for the spatial circle). The lowest energies are
  \[
  S\Delta_{\rm flux}=S E_1=x,\qquad S\Delta_0=S E_2=\frac{8}{3}x ,
  \]
  so \(\Delta_{\rm flux}=\sigma S\) **exactly** and \(\Delta_0=\frac83\sigma S\).
- Twist ratio and flux ratio:
  \[
  r(x)=\frac{\sum_{m\ge0}(-1)^m e^{-x m(m+2)/3}}{Z(x)},\qquad
  Q(x)-1=\frac{Z_{\rm odd}(x)}{Z_{\rm even}(x)},\quad \theta_0=Z_{\rm even}(x)-1 .
  \]

Numerical table (`wilson_checks.py`, double precision):

| \(x=\sigma S^2\) | \(D_2(x)\) | \(r(x)\) | \(Q-1\) | zero-flux trace \(\theta_0\) |
|---:|---:|---:|---:|---:|
| 2 | 0.52451 | 0.76253 | 0.13473 | 4.83e-3 |
| 4 | 0.07269 | 0.96403 | 0.018315 | 2.33e-5 |
| 5 | 0.02687 | 0.98661 | 0.0067379 | 1.62e-6 |
| 5.5 | 0.016315 | 0.99186 | 0.0040868 | 4.27e-7 |
| 5.61 | 0.014619 | 0.99270 | 0.0036611 | 3.18e-7 |
| 6 | 0.0099032 | 0.995055 | 0.0024788 | 1.13e-7 |
| 7 | 0.0036459 | 0.998178 | 0.00091188 | 7.8e-9 |
| 8 | 0.0013416 | 0.999329 | 0.00033546 | 5.4e-10 |
| 10 | 0.00018160 | 0.999909 | 4.54e-5 | 2.6e-12 |

Exact threshold comparisons (`PROVED` algebra + `NUMERICAL` bisection):
\[
\begin{array}{ll}
D_2\le2/137 & \iff x\ge x_D=5.611389\ldots,\\
r\ge\sqrt{2e^{-1/137}-1}=0.992700665\ \text{(necessary)} & \iff x\ge x_r=5.609463\ldots,\\
Q-1\le f^{-1}(1/137)=0.003663036\ \text{(necessary)} & \iff x\ge x_Q=5.609463\ldots,\\
\theta_0\le f^{-1}(1/137)\ \text{(necessary)} & \iff \tfrac83x\ge5.609463\iff x\ge2.103549.
\end{array}
\]
So in the exact 2D model \(D_2\le2/137\) is essentially equivalent to the flux/twist threshold \(x\gtrsim5.61\), while the zero-flux gap alone is much weaker (it would allow \(x\ge2.10\)). At \(x=7\), the values \(r=0.998178\) and \(Q-1=0.0009119\) happen to be numerically almost exactly the 4D E-consequences \(r>0.9981752\), \(Q-1<0.0009132\), illustrating how close the 4D necessary thresholds are to a 2D “rank-2 + flux” saturation. This is an exact toy where area law + large box ⇒ E, but area law alone (any \(x>0\)) does **not** fix \(x\); and the twist/flux bounds are necessary but not sufficient (window \(5.60946\le x<5.61139\)), and can be made arbitrarily non-sufficient by adding neutral modes (§4.1.3).

#### 4.1.3 Product / neutral-sector counterexample (`COUNTEREXAMPLE`)

Take any gauge theory in a phase with an exact Wilson-loop area law and \(\sigma\ell_0^2\) large (e.g. the 2D gauge models at \(x=10\), where \(D_{\rm gauge}=1.816\times10^{-4}\)), and tensor it with a gauge-neutral factor independent of spatial size whose transfer trace is \(1+Nr^n\) (or, alternatively, a decoupled 4D massless free scalar). All Wilson loops lie in the gauge factor and retain the exact area law; the neutral factor contributes to every bracket \(b_i\), so, if it is the same on all four transverse tori,
\[
D_{\rm tot}=15\,b_{\rm neutral}+D_{\rm gauge},\qquad
b_{\rm neutral}=2\log(1+Nr)-\log(1+Nr^2).
\]
With \(r=0.99\): \(N=1,10,100,1000\) gives \(b_{\rm neutral}=0.693,2.398,4.615,6.909\) and \(D_{\rm tot}=10.397,35.968,69.227,103.632\), all \(\gg2/137\) (`NUMERICAL`, `wilson_checks.py`). A decoupled 4D massless scalar makes \(D\to+\infty\) (E_TOYS §2.3). Therefore **no input formulated purely in terms of Wilson loops can imply \(E\) in all gauge theories**; for pure SU(2) the absence of such a neutral sector is a dynamical statement (mass gap + thermal density-of-states), not a consequence of the area law.

#### 4.1.4 Exact 2+1D \(\mathbb Z_2\) gauge transfer matrices (`NUMERICAL`)

To test a *pure gauge* 3D model, we built the exact transfer matrix \(T=D^{1/2}KD^{1/2}\) of 2+1D \(\mathbb Z_2\) gauge theory in the gauge-invariant cycle basis on \(2\times2\) and \(2\times3\) spatial tori (dimensions \(32\) and \(128\); homology sectors \((h_x,h_y)\in\mathbb Z_2^2\) = electric centre flux). All eigenvalues are nonnegative. The model is dual to 3D Ising with critical coupling \(\beta_c=\operatorname{artanh}(e^{-2K_c})\simeq0.7614\) (using the numerical \(K_c\simeq0.221655\)). We computed: ground-state plaquette expectation \(W_{\rm plaq,gs}\) and \(\sigma_{\rm gs}:=-\log W_{\rm plaq,gs}\); the \(1\times2\) rectangle expectation \(W_{1\times2,gs}\) on \(2\times3\); flux-sector gaps \(g_h=-\log(\lambda_{h,\max}/\lambda_{0,\max})\) per time step; thermal twist ratios \(r_x,r_y\); and the full/zero-flux defect brackets \(b_{\rm full}(n),b_{\rm zero}(n)\). Selected \(2\times3\) results:

| \(\beta\) | phase | \(W_{\rm plaq,gs}\) | \(\sigma_{\rm gs}\) | flux gaps \((1,0),(0,1),(1,1)\) | cycle lengths \((2,3,5)\times\sigma_{\rm gs}\) | \(W_{1\times2,gs}\) | \(r_x,r_y\ (n=4)\) | \(b_{\rm full}(4)\) | \(b_{\rm zero}(4)\) |
|---:|---|---:|---:|---|---:|---:|---|---:|---:|
| 0.2 | confined | 0.19827 | 1.6181 | 3.156, 4.840, 7.323 | 3.236, 4.854, 8.091 | 0.04074 | 1.000, 1.000 | 1.45e-5 | 1.2e-10 |
| 0.6 | near crossover | 0.72027 | 0.3281 | 0.453, 0.995, 1.166 | 0.656, 0.984, 1.641 | 0.5756 | 0.708, 0.953 | 0.3279 | 1.5e-3 |
| 0.8 | deconfined | 0.95781 | 0.0431 | 0.0727, 0.3135, 0.3547 | 0.086, 0.129, 0.216 | 0.9328 | 0.130, 0.536 | 1.1143 | 4.2e-4 |
| 1.5 | deconfined | 0.999921 | 7.9e-5 | 5.2e-4, 0.0150, 0.0155 | 1.6e-4, 2.4e-4, 4.0e-4 | 0.99987 | 0.0010, 0.030 | 1.38539 | 1.3e-9 |

On \(2\times2\), \(\beta=0.2\): flux gaps \(3.159,3.159,5.772\) vs. cycle lengths \((2,2,4)\times\sigma_{\rm gs}=3.165,3.165,6.329\); \(b_{\rm full}(n=2)=0.01243<2/137\), \(b_{\rm zero}(2)=2.87\times10^{-5}\); at \(\beta=1.5\): gaps \(0.0101,0.0101,0.0200\), \(W_{\rm plaq,gs}=0.99990\), \(b_{\rm full}(4)=1.38549\approx\log4\), \(b_{\rm zero}(4)=5.15\times10^{-10}\). Also on \(2\times3\) at \(\beta=0.4407,n=4\): \(b_{\rm full}=0.014369<2/137\).

Reading (`NUMERICAL`):
- In the confined phase the area-law coefficient \(\sigma_{\rm gs}\) and the single-wrapping flux gaps satisfy \(\Delta_{\rm flux}\simeq \sigma_{\rm gs}\times(\text{shortest cycle length})\) to within \(0.2\)-\(2.5\%\) (the \((1,1)\) sector is \(\sim9\%\) lower, an interaction/binding effect). \(W_{1\times2,gs}\simeq W_{\rm plaq,gs}^2\) to \(\sim3\%\). Twist ratios \(\to1\) and \(b_{\rm full}\ll2/137\) once the time is larger than the correlation length.
- In the deconfined phase the Wilson loop is perimeter-law (\(W_{\rm plaq}\to1,\sigma\to0\)), flux gaps collapse exponentially in \(\beta\), twist ratios \(\to0\), and \(b_{\rm full}\to\log4=1.386\) from four nearly degenerate flux sectors, while \(b_{\rm zero}\) is tiny. Zero-flux data alone cannot control \(E\); flux degeneracy can fail it by a factor \(\sim95\).
- At fixed \(\beta\) just below crossover (\(\beta=0.6\)), area-law-like behaviour still holds at short scales but \(b_{\rm full}(4)=0.328\gg2/137\): the box/time is not large enough in correlation/string units. At \(\beta=0.4407\), \(n=4\) barely passes on \(2\times3\). This is the 3D analogue of the 2D threshold \(x\sim5.6\) and Smith's \(\sigma\ell_0^2\gtrsim12\).
- The numerics support \(\Delta_{\rm flux}\simeq\sigma L\) for single-wrapping sectors but do not prove it; the \((1,1)\) sector shows the finite-volume/string-picture relation is not exact.

### 4.2 The finite-volume confinement package that does imply \(E\)

The bare area law is too weak; the following quantitative package is sufficient by Smith's deterministic lemmas (and essentially equivalent to \(E\) up to thresholds).

**Definition (FVC, finite-volume confinement package; `PROVED` sufficient).** There exist \(\ell_0\in2M_{\rm B}\mathbb N\), \(K\ge1\), \(m>0\), \(\Theta<\infty\), and a reference \(\ell_{\rm ref}<\ell_0\) such that for all \(N\ge K\) and the four transverse tori \(\mathbb T_i(\ell_0)\) of §2.1:
\[
\operatorname{gap}\bigl(H_{\mathbb T_i(\ell_0)}\bigr)\ge m,\qquad
\vartheta_N^{(i)}\bigl(\ell_{\rm ref}/a_N\bigr)\le\Theta,\qquad
\ell_0\ge \ell_{\rm ref}+\frac1m\log(2055\Theta).
\tag{4.1}
\]
Then Lemma 10.80(b) gives \(D_N(h;\ell_0)\le30\Theta e^{-m(\ell_0-\ell_{\rm ref})}\le2/137\), i.e. \(E\). In confinement language the gap condition decomposes into:
- zero-flux gap \(\Delta_0^{(i)}\ge m_0\);
- every nonzero electric-flux state has energy \(\ge\Delta>0\), with sector trace/multiplicity control \(\sum_{e\ne0}\theta_e^{(i)}(n)\le M e^{-\ell_0\Delta}\) (or directly \(\Sigma_Q\le\eta\));
- thermal/density-of-states trace bound \(\vartheta^{(i)}(\ell_{\rm ref}/a_N)\le\Theta\);
and \(\ell_0\) large enough (thresholds around \(\ell_0\Delta\gtrsim\log(7M/\eta)\), \(\ell_0 m_0\gtrsim\log(2055\Theta)\); Smith's clean sufficient split uses \(\eta\le1/16440\), i.e. \(\ell_0\Delta\gtrsim11.65+\log M\) for SU(2)). By Cor. 4.41 the neutral+flux split gives the clean explicit thresholds \(\Sigma_0+\Sigma_Q\le1/137\Rightarrow E\), and \(E\Rightarrow\Sigma_0+\Sigma_Q\le2/137\) (`PROVED`; ESTIMATE_RELATIONS Prop. S2).

Thus a **quantitative finite-volume confinement input** - string tension/flux gap at scale \(\ell_0\), zero-flux gap at scale \(\ell_0\), and a thermal multiplicity bound at a shorter time - *does* imply \(E\). Conversely, \(E\) supplies the ingredients of (4.1) on all dyadic boxes by Lemma 10.75: the gap is at least \(m_{\ell_0}=\ell_0^{-1}\log(1/q_{\rm dy})>0\) and \(\vartheta^{(i)}(2^{j-1}\ell_0/a_N)\le(50/1708)q_{\rm dy}^{2^{j-1}}\); for large \(j\), taking size \(2^j\ell_0\) and reference time \(2^{j-1}\ell_0\) satisfies (4.1). Hence \(E\) is equivalent (up to explicit thresholds) to a cutoff-uniform gap plus thermal trace on one physical box. A *bare* area law \(W(R,T)\le e^{-\sigma_WRT}\) provides none of the thermal/multiplicity or neutral-gap information, and only an upper bound on one matrix element; it is not FVC.

**What extra form of area law would bridge the gap?** If one had, uniformly in \(N\) at one scale \(\ell_0\), a quantitative finite-volume area-law *lower* bound on the same flux sector, e.g.
\[
\Delta_{\rm flux}=\sigma_W\ell_0(1+o(1)),\qquad
\sigma_W\ell_0^2\ge c_*\quad(c_*\gtrsim9+\log M),
\]
then the flux part of FVC would follow (assuming multiplicity control), and together with zero-flux gap + thermal bound one gets \(E\). The identification \(\Delta_{\rm flux}=\sigma_W\ell_0\) is exactly true in 2D, numerically good for single-wrapping sectors in 3D \(\mathbb Z_2\), and **OPEN** in 4D SU(2) (`CONJECTURE`/string picture).

### 4.3 Established or plausible confinement inputs from the literature

- **Strong-coupling area law (Osterwalder-Seiler 1978; Shen-Zhu-Zhu 2023; Cao-Nissim-Sheffield 2025; One Cube v7 Thm 1-7):** proved at small bare plaquette coupling (normalization-dependent; e.g. SZZ \(|\beta|<1/48\) in 't Hooft convention = Wilson \(\beta_W<1/12\) for SU(2), far below the crossover \(\beta_W\approx2.2\) and the continuum tuning \(\beta_N(h)\ge e^{20}/2\to\infty\)). Outputs are fixed-spacing lattice-unit gaps/area laws, not the cutoff-uniform physical-box FVC. No continuation theorem exists; using them requires the RG crossover (`CROSSOVER_DOSSIER` §1-2). They do not imply \(E\).
- **3D compact U(1) (Göpfert-Mack 1982):** area law/confinement at every coupling, but in 3D and abelian; at weak coupling \(\sigma\sim e^{-c\beta}\to0\), so a fixed lattice box is far below the string/correlation length; no bearing on 4D SU(2) \(E\).
- **Mack-Petkova (1979, 1980) and Kovács-Tomboulis (2000, 2001/2002):** the one established mechanism going *from* centre-vortex/'t Hooft free energy *to* Wilson area law. It consumes exactly the twist-ratio input that \(E\) controls (`PROVED-CONDITIONAL` Theorem 3.4, `PROVED` finite-box Theorem 3.2). It does not run backwards, and in 2D exact gauge models area law holds while the twist ratio tends to 0.
- **Master loop equations / strong-coupling large-N (Chatterjee; Cao-Nissim-Sheffield):** area law in strong-coupling/large-N regimes; not a weak-coupling 4D finite-box theorem.
- **Plausible weak-coupling 4D area-law input:** even if one assumed area law with \(\sigma>0\) uniformly along the tuning, it would not suffice unless it includes the quantitative scale \(\sigma\ell_0^2\) and the neutral/thermal data of FVC (counterexamples §4.1). With those additions it is essentially the full crossover/IR input \(E\) itself.

---

## 5. Logical map and open questions

### 5.1 Relation diagram

```
                         E  (D_N <= 2/137 at one admissible box, all N>=K)
                         |
     PROVED (Lemma 2.1/Thm 2.2)
     +-------------------+-----------------------------+
     |                   |                             |
     v                   v                             v
 twist r_n(k)>=0.998175  zero-flux gap              electric-flux gap
 (vortex F_v<=0.001827)  l0*Delta_0>=6.9985          l0*Delta_flux>=8.9435
     |                                                 |
     | QUOTE: Mack-Petkova (dyadic)                    | PROVED (Thm 3.1)
     v                                                 v
 infinite-volume area law                     winding Wilson loops: <W>=0,
 (PROVED-CONDITIONAL)                         2-pt <= exp(-8.9435 t/l0)
     |
     | PROVED via Kovacs-Tomboulis eq.(11)
     v
 finite-box area-law bound:
 <W[C]> <= 2(q*/(1+q*))^{|A_C|/l0^2} = 2 exp(-6.9994 |A_C|/l0^2)
```

Other arrows:
- `PROVED`: \(E\Rightarrow |\langle W_{\rm contractible}\rangle_{\rm thermal}-w_0|\le0.001825\), and connected correlator \(\le e^{-6.9985 t/\ell_0}\) (Thm 3.3).
- `PROVED`: \(E\Rightarrow\) cutoff-uniform gap + thermal on dyadic tori \(\Rightarrow\) Hypothesis 10.16 \(\Rightarrow\) mass gap/clustering (Smith Lemma 10.75/Prop. 10.76/Thm 1.2).
- `PROVED`: FVC package (gap + thermal on four tori, or split zero-flux gap + flux gap/multiplicity + thermal) \(\Rightarrow E\) (Smith Lemma 10.80/Cor. 4.41).
- `COUNTEREXAMPLE`: area law + \(\sigma>0\) at each coupling \(\nRightarrow E\) (2D \(\mathbb Z_2\), 2D SU(2), product neutral sector; 3D \(\mathbb Z_2\) deconfined phase).
- `OPEN`: \(\Delta_{\rm flux}=\sigma_W\ell_0(1+o(1))\) in 4D SU(2); \(\sigma_W\ell_0^2\) quantitative version of an area-law input; equality of FVC (with only |W| area-law) and \(E\).

### 5.2 Open questions / next bounded tasks

1. **String-picture identification in 4D.** Prove or refute the 4D analogue of \(\Delta_{\rm flux}=\sigma_\ell\ell_0\) (e.g. compare the lowest electric-flux-sector eigenvalue on a spatial torus with the Creutz ratio/static potential at the same coupling). 3D \(\mathbb Z_2\) (this note) and 2D SU(2)/\(\mathbb Z_2\) are testbeds; a 4D \(\mathbb Z_2\) or small-volume SU(2) study is a natural numerical target.
2. **Sub-volume twist bounds.** \(E\) bounds the global twist ratio \(r_n(z)\) on the full box; for a true infinite-volume area law at fixed loops one needs vortex free energies on sub-boxes of size \(\sim R\). Can one prove a local version from the uniform gap + exponential clustering (Smith Hypothesis 10.16)? Or is the Mack-Petkova container theorem the only route?
3. **Sharper Kovács-Tomboulis/container bounds.** The finite-box bound (3.2) loses when \(\alpha\to0\); quantify the best possible area-law bound implied by a single global twist ratio at scale \(\ell_0\), and whether \(E\)'s \(r\ge0.99817\) can be converted into a fixed positive \(\sigma_W\) lower bound with explicit constants (using the dyadic sequence or otherwise).
4. **Pure-gauge counterexample search.** Is there a pure gauge theory with a quantitative finite-volume area law (\(\sigma\ell_0^2\) large) and zero-flux gap but failing \(E\) due to centre-flux multiplicity or huge neutral density of states? The 2D/3D exact models find none (area law + large \(x\) passes), but 4D is open; a product with gauge-neutral matter is a counterexample outside pure gauge.
5. **Update downstream notes.** The sharp constants \(q_*=0.000913243\), \(r\ge0.99817518\), \(\ell_0\Delta_0\ge6.99851\), \(\ell_0\Delta_{\rm flux}\ge8.94351\) should be used wherever E_ROUTES's weaker \(e^{1/548}-1\) or \(8.25\) appears; the KT bound (3.2) can be added to the E \(\Rightarrow\) consequences table.

---

## 6. Files and reproducibility

All files are in `[internal archive]`:

- `wilson_checks.py` - pure Python stdlib, deterministic: (i) constants \(q_*,r_{\min}\), gap bounds; (ii) exact 2D SU(2) heat-kernel sums, thresholds and table; (iii) exact 2D \(\mathbb Z_2\) formula, brute-force checks for \(n=2\), thresholds; (iv) exact 2+1D \(\mathbb Z_2\) transfer matrices on \(2\times2,2\times3\) spatial tori (Wilson loop expectations, homology flux gaps, twist ratios, full/zero defects); (v) product neutral-sector table.
- `wilson_checks.out` - JSON output of `wilson_checks.py` (all numbers quoted above).
- `E_WILSON_LOOPS.md` - this note.

---

## Appendix A - Quick constants for SU(2) E

| quantity | value | status |
|---|---:|---|
| \(D_*\) | \(2/137=0.0145985401\) | `QUOTE` |
| \(q_*=f^{-1}(1/548)\) | \(0.000913242517\) | `PROVED` algebra |
| \(r_{\min}=(1-q_*)/(1+q_*)=\sqrt{2e^{-1/548}-1}\) | \(0.9981751815\) | `PROVED` |
| \(2q_*/(1+q_*)\) | \(0.0018248185\) | `PROVED` |
| \(\ell_0\Delta_0^{(0)}\ge\log(1/q_*)\) | \(6.99850909\) | `PROVED` |
| \(\ell_0\Delta_{\rm flux}^{(0)}\ge\log(7/(q_*(1+q_*)))\) | \(8.94350641\) | `PROVED` |
| KT exponent \(\log((1+q_*)/q_*)\) | \(6.99942191\) | `PROVED` (given KT) |
| \(E\)-necessary twist deficit \(1-r\) | \(\le0.00182482\) | `PROVED` |
| Smith sufficient split \(\ell_0\Delta E\) (Lemma 10.82) | \(\ge11.65+\log m\) | `QUOTE` |
| 2D \(D_2\le2/137\) threshold \(x=\sigma S^2\) (SU(2)) | \(5.611389\) | `NUMERICAL` |
| 2D \(D\le2/137\) threshold \(x\) (\(\mathbb Z_2\)) | \(5.611303\) | `NUMERICAL` |
| 2D necessary thresholds \(x\) (twist / \(Q\) / flux gap) | \(5.609463/5.609463/5.605806\) | `NUMERICAL` |

**One-line conclusion.** \(E\) rigorously implies a quantitative finite-volume confinement bundle (twist/vortex suppression, zero-flux gap \(6.9985/\ell_0\), electric-flux gap/string tension \(8.9435/\ell_0\), finite-volume area-law bound \(2e^{-6.9994|A_C|/\ell_0^2}\), winding-Wilson correlator decay) and, with Mack-Petkova, the infinite-volume area law; but area law/string tension alone cannot imply \(E\), as exact 2D/3D gauge toys and neutral-sector counterexamples show - the missing content is the finite-box thermal/neutral trace and the quantitative flux scale, which is the crossover problem itself.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
