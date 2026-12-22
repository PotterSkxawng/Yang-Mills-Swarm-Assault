# FVC_THEOREM - Exact finite-volume confinement criterion for Smith \(E\) on actual Wilson transfer matrices

**Status labels:** `QUOTE`, `PROVED`, `PROVED-CONDITIONAL`, `PROOF SKETCH WITH GAPS`, `COUNTEREXAMPLE`, `CONJECTURE`; unresolved dynamical statements are marked **OPEN**.

---

## 0. Verdict at a glance

1. **FVC made exact (`PROVED`).** On the actual Wilson transfer matrices there is an exact spectral characterization of Smith's \(E\): for each of the four transverse tori \(\mathbb T_i(\ell_0)\), with excited trace \(\theta_i(t)\), gap traces \(z_i(t)\) (zero-flux) and \(\varphi_i(t)\) (electric-flux), one has
   \[
   D_N(h;\ell_0)=\sum_{i=0}^3 w_i\Bigl[2\log(1+\theta_i(\ell_0))-\log(1+\theta_i(2\ell_0))\Bigr],
   \qquad w_i=2^{3-i},
   \]
   and \(E\iff D_N\le2/137\ \forall N\ge K\). The sharp single-time envelope is
   \[
   \sum_i w_i f(\theta_i(\ell_0))\le D_N\le \sum_i w_i\,2\log(1+\theta_i(\ell_0)),
   \qquad f(t):=2\log(1+t)-\log(1+t^2),
   \]
   with \(b_i\ge\log(1+\theta_i)\) always (so \(E\) forces \(\theta_i<1\), where \(f\) is increasing). The lower and upper single-time boundaries differ by at most \(5.37\times10^{-5}\) (0.368% of \(D_*=2/137\)); no condition using only upper bounds on single-time traces can do better than the upper boundary.
2. **Exact sharp FVC criterion (`PROVED`).** A quantitative confinement datum on the four tori - zero-flux gap \(m_i\), neutral trace at a shorter reference time \(\Theta_i\), and either a flux gap \(+\) flux trace/multiplicity bound \((M_i,\Delta_i)\) or a twist-ratio bound - guarantees \(E\) through the explicit inequality
   \[
   \sum_{i=0}^3 w_i\,2\log(1+X_i)\le \frac{2}{137}
   \]
   holds, with \(X_i=\Theta_i e^{-m_i(\ell_0-t_{0,i})}+M_i e^{-\Delta_i\ell_0}\) (flux version) or \(X_i=(1+\Theta_i e^{-m_i(\ell_0-t_{0,i})})(1+q_i^*)-1\) (twist version). The uniform flux-version threshold is
   \[
   \Theta e^{-m_0\tau}+M e^{-\ell_0\Delta}\le \eta_*:=e^{1/2055}-1=0.0004867364226\ldots,
   \]
   and the twist-version threshold is \((1+\Theta e^{-m_0\tau})(1+q^*)\le e^{1/2055}\).
3. **Optimal constants.** \(C_{\rm opt}:=1/\eta_*=2054.50004055\ldots\) replaces Smith/report's \(2055\) in the full-gap \(+\) thermal FVC (`PROVED`). The sharp per-torus necessary constants from \(E\) are \(t_i=f^{-1}(2/(137w_i))=(0.0009132425,0.0018281576,0.0036630365,0.0073532072)\); the sharp zero-flux gaps are \(\ell_0\Delta_0^{(i)}\ge\log(1/t_i)=(6.998509,6.304447,5.609463,4.912619)\); the sharp electric-flux gaps are \(\ell_0\Delta_{\rm flux}^{(i)}\ge\log(7/t_i)=(8.944419,8.250357,7.555373,6.858529)\), improving report's \(8.943506\) by using \(\varphi_i\le\theta_i\le t_i\). The twist thresholds are \(r_i(k)\ge\sqrt{2e^{-D_*/(2^{3-i})}-1}\) (necessary, e.g. \(0.99817518\) for \(i=0\)). For general compact simple \(G\) with \(M=|Z(G)|^3\), the same formulas hold with \(7\) replaced by \(M-1\) in the flux-gap bound and \(q^*=(M-1)\delta/[M-(M-1)\delta]\) in (2.7); the weights \(w_i=2^{3-i}\) are unchanged.
4. **Necessary/sufficient combinations.** Exact two-time traces are iff; single-time trace bounds are sufficient and necessary up to the explicit \(O(\theta^2)\) slack; the minimal physical sufficient package is \(\{\)zero-flux gap \(+\), neutral thermal trace at shorter time, and flux gap \(+\) flux trace/multiplicity (or twist ratio at \(\ell_0\))\}. Every proper subset fails: neutral-only/zero-flux data miss degenerate flux sectors; twist-only data miss neutral excitations; both gaps without the thermal/multiplicity/scale bound fail on the exact 2D/3D toys. `E` implies this FVC package on a dyadic box \(2^j\ell_0\) for every \(j\ge12\) (`PROVED`, using Smith Lemma 10.75 Step 5 for anisotropic rows).
5. **Checks.** Exact 2D \(\mathbb Z_2\) and 2D SU(2) heat-kernel models bracket the exact \(E\)-threshold \(x_D=5.6113\)/\(5.61139\) by single-time sufficient/necessary thresholds with relative width \(0.03\%\); zero-flux gap alone is far weaker (\(x\ge2.10355\) in SU(2)); twist-only threshold \(x\ge5.60946\) has a strict window. Exact \(2+1\)D \(\mathbb Z_2\) transfer matrices (2×2, 2×3) confirm confined-phase pass, deconfined-phase failure driven entirely by flux degeneracy (\(b_{\rm full}\to\log4=1.386\), \(b_{\rm zero}\sim10^{-9}\)), and near-crossover failure with both gaps positive. Strong-coupling limits (2D \(\mathbb Z_2\) \(\beta\to0\), 2D SU(2) \(x\to\infty\), 0+1D SU(2) heat-kernel \(\kappa\to\infty\)) satisfy FVC with margin; this is fixed-spacing, not Smith's weak-coupling \(\beta_N(h)\ge e^{20}/2\) regime.
6. **Single weakest sufficient condition to attack.** The uniform **short-time total-trace bound**
   \[
   \exists\,\ell_0,K:\quad \forall N\ge K,\ \forall i=0,\dots,3:\qquad
   \theta_i^{(N)}(\ell_0/32)\le s_5:= \eta_*^{1/32}=0.7879123951\ldots
   \]
   is sufficient (`PROVED`: implies \(E\) and the full-gap FVC with \(m=7.6277878/\ell_0\), \(\ell_{\rm ref}=\ell_0/32\), \(\Theta=s_5\), and gives the exact single-time total-trace criterion), strictly weaker than full-gap FVC, and uses no separate gap, flux-multiplicity or twist hypothesis. Proving it for actual SU(2) along Smith's tuning is **OPEN** (weak-coupling many-body trace/crossover problem). Optimal thresholds for \(m=3,4,5\) are \(s_m=\eta_*^{2^{-m}}=(0.385400,0.620806,0.787912)\), slightly weaker than E_ROUTES's \((0.37,0.60,0.78)\).

---

## 1. Actual Wilson transfer data and exact identities

### 1.1 Setting (`QUOTE` Smith §4.8, Lemma 10.75, Prop. 4.36; definitions)

Fix \(G\) compact connected with simple Lie algebra, faithful \(\rho\), odd \(L\ge13\), \(h\ge h_F\), cutoff depth \(N\), \(a_N=L^{-N}\), bare coupling \(\beta_N(h)\), admissible \(\ell_0\in2M_{\rm B}\mathbb N\), \(n=\ell_0/a_N\in\mathbb N\). For \(i=0,1,2,3\) let \(\mathbb T_i=\mathbb T_i(\ell_0)\) be the spatial 3-torus with \(i\) sides \(2\ell_0\) and \(3-i\) sides \(\ell_0\); put
\[
w_i:=2^{3-i}\in\{8,4,2,1\},\qquad w_0+\cdots+w_3=15.
\]
The four tori are exactly the transverse tori of the telescoping identity for \(D_N(h;\ell_0)=16\log Z_N(\ell_0)-\log Z_N(2\ell_0)\). Let \(T_i\) be the normalized positive self-adjoint transfer operator on \(\mathcal H_{\mathbb T_i}=L^2(X_{\mathbb T_i})\) (Perron eigenvalue \(1\), \(T_i\Omega=\Omega\)) and \(P_{0,i}\) the orthogonal projection onto gauge-invariant functions; set
\[
A_i:=T_i^{\,n}P_{0,i}.
\]
For the actual Wilson transfer matrices, \(T_i\) is positivity improving and trace class (for \(\beta>0\)); on \(\mathcal H_{0,i}=P_{0,i}\mathcal H_{\mathbb T_i}\) the eigenvalue \(1\) is simple (for \(\beta>0\)). Let \(K:=Z(G)^3\), \(M:=|K|=|Z(G)|^3\) (for SU(2), \(K\cong(\mathbb Z_2)^3\), \(M=8\)). The commuting centre-twist unitaries \(\mathsf C_k\) (\(k\in K\)) commute with \(T_i\) and \(P_{0,i}\), giving the orthogonal decomposition and electric-flux character projections
\[
\mathcal H_{\mathbb T_i}=\bigoplus_{e\in K}\mathcal H_{e,i},\qquad
T_i=\bigoplus_e T_{i,e},\qquad
\Pi_e=\frac1M\sum_{k\in K}\overline{\chi_e(k)}\,\mathsf C_k .
\]
Here \(\chi_e(k)\) are the characters of \(K\) (for SU(2), \(\chi_e(k)=(-1)^{e\cdot k}\in\{\pm1\}\)); \(\Pi_0\) is the zero-flux (trivial centre) projection. Write the spectrum of \(T_i\) as
\[
\{\lambda_{e,j}^{(i)}\}_{e\in K,j\ge0},\qquad 1=\lambda_{0,0}^{(i)}\ge \lambda_{e,j}^{(i)}\in[0,1),
\]
with \(\lambda_{0,0}\) simple and in the zero-flux sector. For every physical time \(t\in a_N\mathbb Z_{\ge0}\) define energies and traces
\[
E_{e,j}^{(i)}:=-\frac1{a_N}\log\lambda_{e,j}^{(i)}\ge0,\qquad
z_i(t):=\sum_{j\ge1}e^{-tE_{0,j}^{(i)}},\qquad
\varphi_i(t):=\sum_{e\ne0}\sum_{j\ge0}e^{-tE_{e,j}^{(i)}},\qquad
\theta_i(t):=z_i(t)+\varphi_i(t).
\]
(At \(t=n a_N\) this is \(e^{-tE}=\lambda^{t/a_N}\).) In particular
\[
\operatorname{Tr}A_i=1+\theta_i(\ell_0),\qquad
\operatorname{Tr}A_i^2=1+\theta_i(2\ell_0).
\]
Define the zero-flux gap, electric-flux gap and full gap on \(\mathbb T_i\):
\[
\Delta_{0,i}:=\min_{j\ge1}E_{0,j}^{(i)},\qquad
\Delta_{\mathrm{flux},i}:=\min_{e\ne0,j}E_{e,j}^{(i)},\qquad
\Delta_i:=\min(\Delta_{0,i},\Delta_{\mathrm{flux},i}).
\]
Define the flux weight and twist ratios
\[
q_i:=Q_{i,n}-1:=\frac{\varphi_i(\ell_0)}{1+z_i(\ell_0)}\ge0,\qquad
Q_i:=1+q_i=\frac{1+\theta_i(\ell_0)}{1+z_i(\ell_0)},
\]
\[
r_i(k):=\frac{\operatorname{Tr}(\mathsf C_kA_i)}{\operatorname{Tr}(A_i)},\qquad k\in K.
\]
Let \(a_{i,e}:=\operatorname{Tr}(\Pi_eA_i)\); then \(a_{i,e}=\sum_j\lambda_{e,j}^{n}\ge0\), \(a_{i,0}=1+z_i(\ell_0)\), \(\sum_ea_{i,e}=1+\theta_i(\ell_0)\), and \(p_{i,e}:=a_{i,e}/\operatorname{Tr}A_i\) is a probability with \(p_{i,0}=1/(1+q_i)\). For SU(2), \(a_{i,e}=\theta_e(\ell_0)\) and
\[
r_i(k)=1-\frac{2}{1+\theta_i(\ell_0)}\sum_{e:\,\chi_e(k)=-1}a_{i,e}\in(0,1].
\]

### 1.2 Exact identities (`PROVED`; telescoping `QUOTE` Smith Prop. 4.36)

Put \(b_i:=2\log(1+\theta_i(\ell_0))-\log(1+\theta_i(2\ell_0))\). Then:

1. **Telescoping/purity identity.**
   \[
   D_N(h;\ell_0)=\sum_{i=0}^3 w_i\,b_i,\qquad b_i\ge0.
   \]
2. **Purity sandwich.** For every \(i\),
   \[
   b_i\ge\log(1+\theta_i(\ell_0)),\qquad
   f(\theta_i(\ell_0))\le b_i\le 2\log(1+\theta_i(\ell_0)),
   \qquad f(t)=2\log(1+t)-\log(1+t^2).
   \]
   For \(0\le t\le1\), \(f\) is strictly increasing and \(\log(1+t)\le f(t)\le2\log(1+t)\); in particular \(t\le f(t)\le2t\) for \(0\le t\le1/2\).
3. **Exact neutral/flux split.** With \(b_{i,0}:=2\log(1+z_i(\ell_0))-\log(1+z_i(2\ell_0))\ge0\),
   \[
   b_i=b_{i,0}+2\log Q_i-\log Q_i^{(2)},\qquad
   b_i\le b_{i,0}+2\log Q_i=2\log(1+z_i(\ell_0))+2\log(1+q_i),
   \]
   where \(Q_i^{(2)}:=Q_{i,2n}\). Also \(b_i\ge g(z_i(\ell_0),q_i)\) with the sharp joint envelope
   \[
   g(z,q):=2\log\bigl[(1+z)(1+q)\bigr]-\log\bigl[1+z^2+(1+z)^2q^2\bigr].
   \]
4. **Trace power monotonicity.** For \(0<t_1\le t_2\),
   \[
   \theta_i(t_2)=\sum_j\bigl(e^{-t_1E_j}\bigr)^{t_2/t_1}\le \theta_i(t_1)^{t_2/t_1},
   \qquad\text{in particular }\theta_i(2\ell_0)\le\theta_i(\ell_0)^2.
   \]
5. **Exact twist/flux identities.** With \(r_i(k)=\sum_e\overline{\chi_e(k)}p_{i,e}\),
   \[
   p_{i,0}=\frac1Q_i=\frac1M\sum_{k\in K}r_i(k),\qquad
   q_i=\frac{M-\sum_kr_i(k)}{\sum_kr_i(k)}.
   \]
   For SU(2), \(r_i(e)=1\), \(r_i(k)\in(0,1]\), and
   \[
   q_i=\frac{\sum_{k\ne e}(1-r_i(k))}{M-\sum_{k\ne e}(1-r_i(k))},\qquad
   \sum_{k\ne e}(1-r_i(k))=\frac{Mq_i}{1+q_i}.
   \]
   For general order-two \(k\), \(r_i(k)\) is real and \(1-r_i(k)=2\sum_{e:\chi_e(k)=-1}p_{i,e}\le2q_i/(1+q_i)\).

*Proof.* (1) is Smith Prop. 4.36; (2) \(1+\theta_i(\ell_0)=\operatorname{Tr}A_i\ge\operatorname{Tr}A_i^2=1+\theta_i(2\ell_0)\) gives \(b_i\ge\log(1+\theta_i)\); \(\theta_i(2\ell_0)\le\theta_i(\ell_0)^2\) gives \(b_i\ge f(\theta_i)\); dropping \(-\log(1+\theta_i(2\ell_0))\) gives \(b_i\le2\log(1+\theta_i)\). (3) is a rearrangement: in the zero-flux sector the top eigenvalue is \(1\) and the remaining trace is \(z=z_i(\ell_0)\), so \(\operatorname{Tr}((\Pi_0A_i)^2)=1+z_i(2\ell_0)\le1+z^2\) (as \(z_i(2\ell_0)\le z^2\)); in the nonzero-flux sectors the total trace is \((1+z)q\), so the sum of squared sector traces is at most \((1+z)^2q^2\); summing gives \(b_i\ge g\). (4) \(\sum a_j^p\le(\sum a_j)^p\) for \(p\ge1\), \(a_j\in[0,1]\). (5) Fourier inversion and \(\sum_{k\ne e}\chi_e(k)=-1\); SU(2) \(r_i(e)=1\) and \(\chi=\pm1\). \(\square\)

---

## 2. The exact minimal theorem

Throughout this section fix \(\ell_0\in2M_{\rm B}\mathbb N\) and \(K\ge1\); all statements are for every \(N\ge K\), for the actual Wilson transfer matrices above on the four tori \(\mathbb T_i(\ell_0)\). "\(E\) on \(\ell_0\)" means \(D_N(h;\ell_0)\le D_*:=2/137\) for all \(N\ge K\).

### 2.1 Theorem 2.1 - Exact spectral characterization and sharp single-time envelope (`PROVED`)

**(a) Exact iff.** \(E\) on \(\ell_0\) holds iff
\[
\sum_{i=0}^3 w_i\Bigl[2\log(1+\theta_i(\ell_0))-\log(1+\theta_i(2\ell_0))\Bigr]\le \frac{2}{137}
\qquad\forall N\ge K. \tag{2.1}
\]

**(b) Single-time envelope.** Let \(X=(X_i)_{i=0}^3\in[0,1]^4\). Then:
\[
\sum_{i=0}^3 w_i\,2\log(1+X_i)\le D_*\quad\text{and}\quad \theta_i(\ell_0)\le X_i\ \forall i
\quad\Longrightarrow\quad E\text{ on }\ell_0. \tag{2.2}
\]
Conversely,
\[
E\text{ on }\ell_0\quad\Longrightarrow\quad
\sum_{i=0}^3 w_i\,f(\theta_i(\ell_0))\le D_*. \tag{2.3}
\]
The two envelopes differ pointwise by \(\sum_i w_i\log(1+X_i^2)\). On the sufficient boundary (2.2), this difference is at most \(5.3668\times10^{-5}\) (exact simplex maximum, \(0.368\%\) of \(D_*\)); a short rigorous bound is as follows. Writing \(y_i:=2\log(1+X_i)\), one has \(\sum w_i y_i\le D_*\), hence \(y_i\le D_*\), \(X_i=e^{y_i/2}-1\le y_i/[2(1-D_*/2)]\), and
\[
\sum_i w_i\log(1+X_i^2)\le \sum_i w_iX_i^2
\le \frac{1}{4(1-D_*/2)^2}\sum_i w_i y_i^2
\le \frac{D_*^2}{4(1-D_*/2)^2}=5.4066\times10^{-5}.
\]
Boundary (2.2) is exact for single-time upper bounds: no condition of the form "\(\theta_i\le X_i\) and \(X\in\mathcal S\)" with \(\mathcal S\) strictly larger than \(\{X\in[0,1]^4:\sum w_i2\log(1+X_i)\le D_*\}\) can imply \(E\) uniformly over positive transfer spectra, because for every \(X\) violating it there is a positive spectrum with \(\theta_i(\ell_0)=X_i\) and \(\theta_i(2\ell_0)\to0\) (many tiny eigenvalues), for which \(b_i\to2\log(1+X_i)\) and \(D_N>D_*\).

**(c) Sharp necessary one-torus bounds.** Under \(E\) on \(\ell_0\), for each \(i\):
\[
\theta_i(\ell_0)\le t_i:=f^{-1}\!\Bigl(\frac{D_*}{w_i}\Bigr),\qquad
z_i(\ell_0)\le t_i,\qquad \varphi_i(\ell_0)\le t_i,\qquad q_i\le t_i,
\]
\[
\Delta_{0,i}\ge \frac1{\ell_0}\log\frac1{t_i},\qquad
\Delta_i\ge \frac1{\ell_0}\log\frac1{t_i},\qquad
\Delta_{\mathrm{flux},i}\ge \frac1{\ell_0}\log\frac{M-1}{t_i}, \tag{2.4}
\]
\[
r_i(k)\ge \sqrt{2e^{-D_*/w_i}-1}=\frac{1-t_i}{1+t_i}\quad(k\ne e,\ \text{order-two/SU(2)}), \tag{2.5}
\]
and for general \(k\), \(\operatorname{Re}r_i(k)\ge(1-t_i)/(1+t_i)\). For SU(2), (2.4) gives the sharp flux bound \(\ell_0\Delta_{\mathrm{flux},i}\ge\log(7/t_i)\) (stronger than report's \(\log(7/(t_i(1+t_i)))\)).

*Proof.* (a) is §1.2(1). (b) If \(\theta_i\le X_i\), then \(b_i\le2\log(1+\theta_i)\le2\log(1+X_i)\), giving (2.2). Under \(E\), each \(w_ib_i\le D_*\), so \(b_i\le D_*/w_i<1\); since \(b_i\ge\log(1+\theta_i)\), \(\theta_i\le e^{D_*/w_i}-1<0.0074<1\). On \([0,1]\), \(f\) is increasing, so \(f(\theta_i)\le b_i\le D_*/w_i\) yields \(\theta_i\le t_i\); summing \(w_if(\theta_i)\le\sum w_ib_i=D_N\le D_*\) gives (2.3). The exactness of the boundary follows by taking for each \(i\) a positive spectrum (realizable as a positive self-adjoint transfer operator with simple Perron eigenvalue \(1\), and by arbitrarily small positive perturbation with strictly positive kernel) with excited eigenvalues summing to \(X_i\) while their sum of squares tends to \(0\) (many tiny eigenvalues, dimension allowed to grow); then \(b_i\to2\log(1+X_i)\) and \(D_N>D_*\) whenever \(\sum_iw_i2\log(1+X_i)>D_*\). For (c): \(z_i,\varphi_i\le\theta_i\le t_i\), \(q_i=\varphi_i/(1+z_i)\le\theta_i\le t_i\); the largest excited transfer eigenvalue satisfies \(\lambda^n\le\theta_i(\ell_0)\le t_i\), so every excited physical energy \(E=-a_N^{-1}\log\lambda\ge\ell_0^{-1}\log(1/t_i)\), giving \(\Delta_{0,i}\) and \(\Delta_i\); for the flux gap, there are \(M-1\) nonzero flux sectors, each with \(a_{i,e}=\sum_j\lambda_{e,j}^n\ge\lambda_{e,\max}^n\), hence
\((M-1)\max_{e\ne0}\lambda_{e,\max}^n\le\sum_{e\ne0}a_{i,e}=\varphi_i(\ell_0)\le t_i\), giving the bound. (If a sector were empty, replace \(M-1\) by the number of occupied nonzero sectors.) (2.5): \(p_{i,0}=1/(1+q_i)\ge1/(1+t_i)\); for order-two \(k\), \(r_i(k)=1-2u_k\) with \(u_k\le1-p_{i,0}\le t_i/(1+t_i)\), so \(r_i(k)\ge(1-t_i)/(1+t_i)\); general \(k\): \(1-\operatorname{Re}r_i(k)\le2(1-p_{i,0})\le2t_i/(1+t_i)\). The equality \(\sqrt{2e^{-D_*/w_i}-1}=(1-t_i)/(1+t_i)\) follows from \(e^{-f(t)}=(1+t^2)/(1+t)^2\). \(\square\)

**Remark 2.1a (why \(E\Rightarrow\theta_i<1\) is not circular).** The bound \(f(\theta)\le b\) alone would not upper-bound \(\theta\) because \(f(\theta)\to0\) as \(\theta\to\infty\); the missing monotonicity is supplied by \(b\ge\log(1+\theta)\) (from \(\operatorname{Tr}A_i^2\le\operatorname{Tr}A_i\)), which first forces \(\theta_i\le e^{D_*/w_i}-1<0.0074\), and only then is \(f\) monotone.

### 2.2 Theorem 2.2 - Sharp gap-thermal-flux-twist FVC criterion (`PROVED`)

Let \(0\le t_{0,i}^{(N)},t_{f,i}^{(N)}\le\ell_0\) be physical times in \(a_N\mathbb Z\) (not necessarily equal). Suppose that for all \(N\ge K\) and each \(i=0,1,2,3\) there exist numbers \(m_i>0\), \(\Delta_i>0\), \(\Theta_i\ge0\), \(\Phi_i\ge0\) such that:
\[
\text{(G0)}\quad \Delta_{0,i}\ge m_i,\qquad
\text{(T0)}\quad z_i(t_{0,i})\le\Theta_i,\qquad
\text{(F0)}\quad \Delta_{\mathrm{flux},i}\ge\Delta_i,\qquad
\varphi_i(t_{f,i})\le\Phi_i, \tag{2.6}
\]
or, as an alternative to (F0), either the direct flux trace bound \(\varphi_i(\ell_0)\le M_i e^{-\ell_0\Delta_i}\) (some \(M_i\ge1\)), or the SU(2) twist-ratio bound
\[
\text{(Tw)}\quad r_i(k)\ge1-\delta_i\quad\forall k\ne e
\quad\Longrightarrow\quad q_i\le q_i^*:=\frac{(M-1)\delta_i}{M-(M-1)\delta_i}. \tag{2.7}
\]
or for general \(G\), \(\operatorname{Re}r_i(k)\ge1-\delta_i\) for all \(k\ne e\) (same implication to \(q_i^*\)). The converse single-twist direction is weaker: \(q_i\le q\) implies \(r_i(k)\ge(1-q)/(1+q)\) for each order-two \(k\), and \(\operatorname{Re}r_i(k)\ge(1-q)/(1+q)\) in general. Define
\[
z_i^*:=\Theta_i e^{-m_i(\ell_0-t_{0,i})},\qquad
\phi_i^*:=\Phi_i e^{-\Delta_i(\ell_0-t_{f,i})}
\]
and set
\[
X_i:=
\begin{cases}
z_i^*+\phi_i^* &\text{in the flux cases (2.6) or direct flux bound},\\[2mm]
(1+z_i^*)(1+q_i^*)-1 &\text{in the twist case (2.7)}.
\end{cases}
\]
Then:
\[
\boxed{\ \sum_{i=0}^3 w_i\,2\log(1+X_i)\le \frac{2}{137}\quad\forall N\ge K
\quad\Longrightarrow\quad E\text{ on }\ell_0.\ } \tag{2.8}
\]
In particular, with uniform constants \(m_i\ge m_0\), \(\Delta_i\ge\Delta\), \(\Theta_i\le\Theta\), \(\Phi_i\le\Phi\) and fixed reference times \(t_0,t_f\in a_N\mathbb Z\cap[0,\ell_0]\), writing \(\tau_0=\ell_0-t_0\), \(\tau_f=\ell_0-t_f\), (2.8) is implied by the single explicit inequality
\[
\sum_{i=0}^3 w_i\,2\log\!\Bigl(1+\Theta e^{-m_0\tau_0}+\Phi e^{-\Delta\tau_f}\Bigr)\le \frac{2}{137}. \tag{2.9}
\]
If all four \(X_i\le X\) are bounded uniformly, (2.9) reduces to
\[
\Theta e^{-m_0\tau_0}+\Phi e^{-\Delta\tau_f}\le \eta_*:=e^{1/2055}-1=0.000486736422614\ldots; \tag{2.10}
\]
for the direct multiplicity bound \(t_f=0,\Phi=M\) this is \(\Theta e^{-m_0\tau_0}+M e^{-\ell_0\Delta}\le\eta_*\). For the twist case, with \(z_i^*\le Z\) uniformly, (2.8) is implied by
\[
(1+Z)(1+q^*)\le e^{1/2055},\qquad Z=\Theta e^{-m_0\tau_0}. \tag{2.11}
\]

*Proof.* Since every zero-flux excited state has energy \(\ge m_i\),
\(z_i(\ell_0)=\sum_{j\ge1}e^{-(\ell_0-t_{0,i})E_{0,j}}e^{-t_{0,i}E_{0,j}}\le e^{-m_i(\ell_0-t_{0,i})}z_i(t_{0,i})\le z_i^*\).
Similarly \(\varphi_i(\ell_0)\le\Phi_i e^{-\Delta_i(\ell_0-t_{f,i})}=\phi_i^*\). Thus \(\theta_i(\ell_0)=z_i+\varphi_i\le z_i^*+\phi_i^*=X_i\). In the twist case, \(\varphi_i(\ell_0)=(1+z_i(\ell_0))q_i\le(1+z_i^*)q_i^*\), so \(\theta_i(\ell_0)\le(1+z_i^*)(1+q_i^*)-1=X_i\). Theorem 2.1(b) gives (2.8). For (2.9)-(2.11): if all \(X_i\le X\), the LHS of (2.8) is at most \(2(\sum_iw_i)\log(1+X)=30\log(1+X)\), and \(30\log(1+X)\le D_*\iff X\le e^{D_*/30}-1=e^{1/2055}-1=\eta_*\). In the twist case \(X_i\le(1+Z)(1+q^*)-1\), so \(2\log(1+X_i)\le2\log[(1+Z)(1+q^*)]\); the uniform bound \(30\log[(1+Z)(1+q^*)]\le D_*\) is (2.11). (If \(t_f=t_0=\ell_{\rm ref}\) and only total thermal trace \(\theta_i(\ell_{\rm ref})\le\Theta\) is assumed, take \(\Phi=\Theta\) and \(\varphi_i(t_f)\le\theta_i(t_f)\le\Theta\).) \(\square\)

**Corollary 2.3 - Optimal full-gap FVC (report §4.2 sharpened, `PROVED`).** Suppose there are \(m>0\), numbers \(\Theta_i\ge0\) (\(i=0,\dots,3\)), and \(\ell_{\rm ref}<\ell_0\) with \(\ell_{\rm ref}/a_N\in\mathbb N\) such that on all four tori
\[
\Delta_i\ge m,\qquad \theta_i(\ell_{\rm ref})\le \Theta_i.
\]
Then \(\theta_i(\ell_0)\le\Theta_i e^{-m(\ell_0-\ell_{\rm ref})}\), so (2.8) holds on \(\ell_0\) whenever
\[
\sum_{i=0}^3w_i\,2\log\!\Bigl(1+\Theta_i e^{-m(\ell_0-\ell_{\rm ref})}\Bigr)\le\frac{2}{137}.
\]
For uniform \(\Theta_i\le\Theta\), the sharp uniform form is
\[
\Theta e^{-m(\ell_0-\ell_{\rm ref})}\le\eta_*=e^{1/2055}-1
\quad\Longleftrightarrow\quad
\ell_0\ge\ell_{\rm ref}+\frac1m\bigl(\log\Theta+\log C_{\rm opt}\bigr), \tag{2.12}
\]
with \(C_{\rm opt}=1/\eta_*=2054.500040551\ldots\). In particular the report/Smith condition \(\ell_0\ge\ell_{\rm ref}+m^{-1}\log(2055\Theta)\) implies (2.12) (and hence \(E\)) because \(C_{\rm opt}<2055\); conversely (2.12) permits \(\ell_0-\ell_{\rm ref}\) smaller by \(m^{-1}\log(2055/C_{\rm opt})=m^{-1}\log(1.0002434\ldots)\). This is the exact optimum for the full-gap \(+\) total-thermal package: it is precisely the single-time envelope boundary (2.2).

### 2.3 Theorem 2.4 - Sharp necessary consequences of \(E\) (`PROVED`)

Assume \(E\) on \(\ell_0\). Put \(\delta_i:=D_*/w_i\) and \(t_i=f^{-1}(\delta_i)\). Then for all \(N\ge K\) and \(i=0,1,2,3\):
1. \(\theta_i(\ell_0)\le t_i<1\), \(z_i(\ell_0)\le t_i\), \(\varphi_i(\ell_0)\le t_i\), \(q_i\le t_i\), and \(g(z_i(\ell_0),q_i)\le\delta_i\).
2. \(\ell_0\Delta_{0,i}\ge\log(1/t_i)\) and \(\ell_0\Delta_i\ge\log(1/t_i)\).
3. \(\ell_0\Delta_{\mathrm{flux},i}\ge\log((M-1)/t_i)\); for SU(2) with \(M=8\), \(\ell_0\Delta_{\mathrm{flux},i}\ge\log(7/t_i)\).
4. For SU(2), \(r_i(k)\ge(1-t_i)/(1+t_i)=\sqrt{2e^{-\delta_i}-1}\) for all \(k\ne e\); for general \(G\) and order-two \(k\), \(r_i(k)\ge(1-t_i)/(1+t_i)\), and \(\operatorname{Re}r_i(k)\ge(1-t_i)/(1+t_i)\) for all \(k\).
5. Conversely, if the actual transfer data satisfy (2.6)-(2.7) and (2.8), then \(E\) holds on \(\ell_0\). Thus (2.6)-(2.8) is sufficient and its individual consequences (2.4)-(2.5) are necessary.

Numerical constants are in §3. In particular for SU(2), \(i=0\):
\[
t_0=0.000913242517156\ldots,\quad
\ell_0\Delta_0^{(0)}\ge6.998509086\ldots,\quad
\ell_0\Delta_{\mathrm{flux}}^{(0)}\ge8.944419235\ldots,
\]
\[
q\le t_0,\qquad r_0(k)\ge0.998175181\ldots\ (k\ne0).
\]
The bound \(8.944419235\) replaces report's \(8.943506409\) (which used \(\varphi_i\le q_*(1+q_*)\) instead of the sharper \(\varphi_i\le\theta_i\le t_i\)); \(8.943506\) remains valid and is report's stated number.

### 2.4 Theorem 2.5 - \(E\Rightarrow\) FVC on a dyadic box, explicit \(j\ge12\) (`PROVED`)

Assume \(E\) on \(\ell_0\): \(D_N(h;\ell_0)\le2/137\) for all \(N\ge K\). Put
\[
C_*:=\frac{1708}{25},\qquad q:=C_*\sup_{N\ge K}D_N(h;\ell_0)\le q_{\max}:=\frac{3416}{3425},\qquad
m_{\ell_0}:=\frac1{\ell_0}\log\frac1q.
\]
For \(j\ge1\) let \(S_j:=2^j\ell_0\), \(\delta_j:=D_N(h;S_j)\) (for any \(N\ge K\)), and let \(\mathbb T_i(S_j)\) be the four transverse tori of the box \(S_j\). Then for every \(j\ge1\), every \(N\ge K\), and every \(i=0,1,2,3\):
1. \(\delta_j\le C_*^{-1}q^{2^j}\) (Smith Lemma 10.75(a)); hence on \(\mathbb T_i(S_j)\),
   \[
   \Delta_i^{(j)}\ge \frac1{S_j}\log\frac{1}{t(\delta_j/w_i)}\ge \frac1{\ell_0}\log\frac1q=m_{\ell_0}, \tag{2.13}
   \]
   where \(t(\varepsilon)=f^{-1}(\varepsilon)\). For \(\varepsilon\le D_*\) one has \(t(\varepsilon)\le t_3<1/2\) and \(f(t)\ge t\) on \([0,1/2]\), so \(t(\delta_j/w_i)\le\delta_j/w_i\le\delta_j=C_*^{-1}q^{2^j}\); hence \(\log(1/t(\delta_j/w_i))\ge\log(C_*q^{-2^j})=2^j\log(1/q)+\log C_*\ge2^j\log(1/q)\).
2. At the reference time \(S_j/2=2^{j-1}\ell_0\),
   \[
   \theta_i^{(j)}(S_j/2)\le \Theta_{i,j}:=2b_i^{\rm S}\,\delta_{j-1}\le 2b_i^{\rm S}C_*^{-1}q^{2^{j-1}}, \tag{2.14}
   \]
   where \((b_0^{\rm S},b_1^{\rm S},b_2^{\rm S},b_3^{\rm S})=(1,251/125,4047/1000,4111/500)\) are the constants in Smith's proof of Lemma 10.75, Step 5 (applied with \(v_0=(j-1)\mathbf 1\), \(w=(2,\dots,2,1,\dots,1,0_\mu)\) having \(i\) entries \(2\) and \(3-i\) entries \(1\); the claim gives \(p_\mu(v_0+w)\le b_i^{\rm S}\delta_{j-1}\), hence \(\theta=e^p-1\le2p\)).
3. Consequently, for every \(j\ge12\) the report full-gap FVC datum holds on the single box \(S_j\): gap \(\ge m_{\ell_0}\) on all four tori, thermal trace at reference \(S_j/2\) bounded by \(\Theta_{i,j}\), and
   \[
   \Theta_{i,j}e^{-m_{\ell_0}S_j/2}\le 2b_i^{\rm S}C_*^{-1}q^{2^j}
   \quad\Longrightarrow\quad
   \sum_iw_i\,2\log\!\Bigl(1+2b_i^{\rm S}C_*^{-1}q^{2^j}\Bigr)\le\frac{2}{137}
   \]
   for all \(j\ge12\). Indeed \(2b_3^{\rm S}C_*^{-1}=0.2406908665\ldots\), and at \(j=12\), \(q_{\max}^{4096}=\exp(-4096\log(3425/3416))=\exp(-10.7774)=2.09\times10^{-5}<\eta_*/(2b_3^{\rm S}C_*^{-1})=0.002022\), while for \(j=11\) the uniform test fails (\(2^{11}\log(1/q_{\max})=5.3887<6.2035\)). The per-torus weighted version can hold at a slightly smaller \(j\), but \(j\ge12\) is uniform. At \(j=12\) the margin is large enough that even the factor-2 loss in passing to the separate neutral/flux split form (2.8) holds: \(2\cdot2b_3^{\rm S}C_*^{-1}q_{\max}^{4096}=1.01\times10^{-5}\ll\eta_*/2\).

Thus \(E\) (at \(\ell_0\)) implies the FVC package (at the dilated box \(S_j=2^j\ell_0\), \(j\ge12\)) and, by Theorem 2.2, that FVC package implies \(E\). **\(E\) is equivalent to the existence of a box and a quantitative FVC datum of Theorem 2.2, up to the explicit dyadic dilation \(j\ge12\) and the \(O(\theta^2)\) single-time slack.** It is not proved equivalent on the same box without a short-time trace input.

*Proof.* (1) For the box \(S_j\), the telescoping identity gives \(D_N(h;S_j)=\sum_iw_ib_i^{(j)}\) with \(b_i^{(j)}\) the four brackets at box \(S_j\); since \(b_i^{(j)}\ge0\), \(b_i^{(j)}\le\delta_j/w_i\). By Theorem 2.1(b) and \(b_i^{(j)}\ge f(\theta_i^{(j)}(S_j))\), \(\theta_i^{(j)}(S_j)\le t(\delta_j/w_i)\). Since \(\lambda_{\max}^{n_j}\le\theta\), with \(n_j=S_j/a_N\), \(\Delta_i^{(j)}\ge S_j^{-1}\log(1/t(\delta_j/w_i))\). For \(t\le1/2\), \(f(t)\ge t\), so \(t(\delta_j/w_i)\le\delta_j/w_i\le\delta_j=C_*^{-1}q^{2^j}\); hence \(\log(1/t)\ge\log(C_*q^{-2^j})=2^j\log(1/q)+\log C_*\ge2^j\log(1/q)\). Dividing by \(S_j=2^j\ell_0\) gives (2.13). (2) is the Step 5 claim quoted above; the remaining estimate is elementary. (3) follows from Corollary 2.3 and the numerical inequality checked in `checks.py`/`checks.out`. \(\square\)

**Remark 2.5a (where the anisotropic thermal bound comes from).** Smith Lemma 10.75(c) as printed states the half-time bound only on the cubic torus \(\mathbb T^{(j)}\), which corresponds to \(\mathbb T_0(S_j)\) in our notation. The four tori \(\mathbb T_i(S_j)\) with \(i\ge1\) are anisotropic; their half-time traces are controlled by the same Step 5 claim of the proof of Lemma 10.75 with \(k=i\) entries equal to \(2\), producing the factor \(b_i^{\rm S}\le b_3^{\rm S}\). This is why our \(j\ge12\) is slightly larger than the cubic-only estimate \(j\ge11\); it makes the necessity direction valid on all four tori simultaneously.

### 2.5 Theorem 2.6 - Minimality: which combinations are necessary/sufficient (`PROVED` + `COUNTEREXAMPLE`)

The following table classifies the ingredient combinations. "Necessary" means under \(E\) (per torus, with sharp constants of Theorem 2.4, or on a dyadic box for the combined FVC datum of Theorem 2.5).

| Data / combination | Sufficient for \(E\)? | Necessary under \(E\)? | Reason / counterexample if not sufficient |
|---|---|---|---|
| Exact \(\{z_i,\varphi_i\}\) at \(\ell_0\) and \(2\ell_0\) (or \(\{\theta_i(\ell_0),\theta_i(2\ell_0)\}\)) | Yes, iff (2.1) | Yes, iff | exact identity §1.2(1) |
| Single-time total traces \(X_i\ge\theta_i(\ell_0)\) with \(\sum w_i2\log(1+X_i)\le D_*\) | Yes (2.2) | Up to explicit \(O(\theta^2)\) slack: \(E\Rightarrow\sum w_if(\theta_i)\le D_*\), boundary gap \(5.37\times10^{-5}\) | optimal single-time sufficient envelope; exactness shown in §2.1 |
| Zero-flux gap \(m_0\) + neutral thermal \(z_i(t_0)\le\Theta\) + flux gap \(\Delta\) + flux trace/multiplicity \(\varphi_i(t_f)\le\Phi\) | Yes; sharp sufficient inequality (2.8) (flux version) | \(E\Rightarrow\) high-multiplicity sharp bounds (2.4); combined package on dyadic box \(j\ge12\) (Thm 2.5) | minimal physical package; no proper subset suffices (below) |
| Zero-flux gap + neutral thermal \(+\), instead of flux gap/M, twist ratios \(r_i(k)\ge1-\delta\) at \(\ell_0\) | Yes; sharp sufficient inequality (2.8) with \(q_i^*(\delta)\) | \(E\Rightarrow r_i(k)\ge\sqrt{2e^{-\delta_i}-1}\) (2.5); twist implies \(q_i\le q_i^*\) via Fourier (converse gives the single-k bound) | flux gap not needed; twist controls only charged weight \(q_i\), not neutral trace/purity |
| Full gap \(m\) + total thermal trace \(\theta_i(\ell_{\rm ref})\le\Theta\) (report FVC) | Yes, Cor. 2.3 with \(C_{\rm opt}\) | \(E\Rightarrow\) on dyadic box \(j\ge12\) (Thm 2.5) | simplest physical package (ties both sectors to one total trace and one gap); implies the flux split bound (2.8) with a factor-2 loss if neutral and flux are bounded separately; optimal constant 2054.50 vs 2055 |
| Both gaps \(>0\) only (no thermal/multiplicity/box-size bound) | **No** (`COUNTEREXAMPLE`) | Gaps are necessary by (2.4) | 2D SU(2) heat-kernel has both gaps positive for every \(x>0\), yet \(D_2>2/137\) for \(x<5.61139\); 3D \(\mathbb Z_2\) \(\beta=0.6,n=4\) has \(n\Delta_0=7.24>0\), shortest \(n\Delta_{\rm flux}=1.81>0\), yet \(b_{\rm full}=0.328>2/137\) |
| Zero-flux gap/trace only (no flux/twist control) | **No** (`COUNTEREXAMPLE`) | Yes (Thm 2.4(1)-(2)) | diagonal transfer with \(M=8\) degenerate flux ground states: zero-flux sector rank one, all twists \(0\), \(D=15\log8=31.19\gg2/137\) (E_ROUTES B2; 2D/3D deconfined phase) |
| Twist ratios / flux weights only (no neutral control) | **No** (`COUNTEREXAMPLE`) | Yes (2.5) | positive \(2\times2\) neutral Markov block \(T=\begin{pmatrix}1-a&a\\ a&1-a\end{pmatrix}\) with all twists \(=1\), \(Q_i=1\): \(\theta=\varepsilon=(1-2a)^n\), \(D=8f(\varepsilon)>D_*\) for \(\varepsilon>t_0=0.00091324\); direct sums make \(D\to\infty\). Product gauge×neutral counterexample: 2D \(\mathbb Z_2\) at \(x=10\) plus \(N\) neutral states gives \(D_{\rm tot}>10\) with unchanged Wilson loops |
| Twist + neutral gap/trace, no flux gap | Yes (twist version of Thm 2.2) | Twist bounds do not follow from neutral data; they follow from flux bound or are independent input | minimal alternative; no flux gap required |
| Short-time total trace bound S1\(_5\) (below) | Yes (§5) | Not necessary for \(E\) | strictly weaker than full-gap FVC (full-gap FVC \(\nRightarrow\) S1\(_5\)); OPEN to verify |

**Proof of the counterexample claims.** The neutral block is a positive reflection-positive symmetric matrix; taking \(\varepsilon=t_0\) gives \(8f(\varepsilon)=8f(t_0)=8(D_*/8)=D_*\) exactly, and any \(\varepsilon>t_0\) fails. It carries trivial centre action, so all \(r_i(k)=1\) and \(Q_i=1\). The degenerate flux diagonal transfer has one vacuum eigenvalue \(1\) in the zero-flux sector and one eigenvalue \(1\) in each of the seven nonzero SU(2) flux sectors; then \(b_i=2\log8-\log8=\log8\) per bracket, \(D=15\log8=31.1916>D_*\), while zero-flux trace is \(0\) at every time. The 2D/3D failures are exact finite-dimensional examples detailed in §4. All labels in the table are justified by the cited theorem or counterexample. \(\square\)

**Conclusion of §2 (the exact minimal theorem).** On the actual Wilson transfer matrices, the minimal logically complete statement is:

- **iff:** the exact two-time purity identity (2.1);
- **sharp sufficient single-time form:** (2.2), with necessary envelope (2.3) differing by at most \(5.37\times10^{-5}\) in \(D\)-units;
- **minimal physical sufficient package:** either \(\{\)zero-flux gap, neutral thermal trace at a shorter time, flux gap \(+\) flux trace/multiplicity\(\}\) or \(\{\)zero-flux gap, neutral thermal trace, twist-ratio bound at box time\(\}\), combined through the single inequality (2.8); \(E\) implies this package on a dyadic box \(j\ge12\);
- **no proper subset suffices** (Theorem 2.6 table).

---

## 3. Optimal constants

All numbers below are produced by `checks.py` (`checks.out`), double precision with exact identities; labels `PROVED` for algebraic formulas and numerical evaluation for decimal digits.

### 3.1 Per-torus necessary constants from \(E\) (SU(2), \(M=8\))

With \(D_*=2/137=0.0145985401459854\), \(w=(8,4,2,1)\), \(\delta_i=D_*/w_i\):

| \(i\) | sides of \(\mathbb T_i\) | \(w_i\) | \(\delta_i\) | \(t_i=f^{-1}(\delta_i)\) | \(t_i^{\rm up}=e^{\delta_i/2}-1\) | \(\ell_0\Delta_0^{(i)}\ge\log(1/t_i)\) | \(r_{\min}^{(i)}=\sqrt{2e^{-\delta_i}-1}\) | \(\ell_0\Delta_{\rm flux}^{(i)}\ge\log(7/t_i)\) | report \(\log\frac{7}{t_i(1+t_i)}\) |
|---:|---|---:|---:|---:|---:|---:|---:|---:|---:|
| 0 | \((\ell_0,\ell_0,\ell_0)\) | 8 | 0.0018248175 | **0.000913242517** | 0.000912825131 | **6.998509086** | **0.9981751815** | **8.944419235** | 8.943506409 |
| 1 | \((2\ell_0,\ell_0,\ell_0)\) | 4 | 0.0036496350 | 0.001828157642 | 0.001826483511 | 6.304446572 | 0.9963503568 | 8.250356721 | 8.248530233 |
| 2 | \((2\ell_0,2\ell_0,\ell_0)\) | 2 | 0.0072992701 | 0.003663036490 | 0.003656303064 | 5.609462834 | 0.9927006648 | 7.555372983 | 7.551716639 |
| 3 | \((2\ell_0,2\ell_0,2\ell_0)\) | 1 | 0.0145985401 | 0.007353207196 | 0.007325974680 | 4.912618708 | 0.98540094 | 6.858528857 | 6.851202553 |

Closed forms: \(t_i=(1-\sqrt{1-d_i^2})/d_i\) with \(d_i=e^{\delta_i}-1\) (equivalently \(e^{-\delta_i}=(1+t_i^2)/(1+t_i)^2\)); \(r_{\min}^{(i)}=(1-t_i)/(1+t_i)=\sqrt{2e^{-\delta_i}-1}\). The upper number \(t_i^{\rm up}=e^{\delta_i/2}-1\) is the sharp per-torus threshold if one replaces the purity lower bound \(f\) by the single-time upper bound \(2\log(1+\theta)\); note \(t_i^{\rm up}<t_i\) by \(O(t_i^2)\), the intrinsic slack. \(t_i\le f(t_i)\le2t_i\) on this range.

**Flux gap sharpening.** The \(\log(7/t_i)\) column uses \(\varphi_i(\ell_0)\le\theta_i(\ell_0)\le t_i\) and the seven nonzero SU(2) sectors. report's value \(8.943506\) used only the weaker \(q_i\le t_i\), \(\varphi_i\le t_i(1+t_i)\); both are valid, and \(\log(7/t_0)=8.944419235\ldots\) is sharper. If the lowest flux energy has total degeneracy \(d\ge7\), replace \(7\) by \(d\): \(\ell_0\Delta_{\rm flux}\ge\log(d/t_0)\). Correspondingly the finite-volume string tension satisfies \(\sigma_\ell\ell_0^2=\Delta_{\rm flux}\ell_0\ge8.944419+\log(d/7)\).

### 3.2 Optimal FVC thresholds

Let \(\eta_*:=e^{D_*/30}-1=e^{1/2055}-1=0.0004867364226148006\ldots\). Then:

- **Uniform single-time sufficient threshold:** \(\theta_i(\ell_0)\le X\) for all \(i\) and \(X\le\eta_*\) implies \(D\le30\log(1+\eta_*)=D_*\). Equivalently \(\sum_iw_i2\log(1+X_i)\le D_*\) in the per-torus form.
- **Uniform necessary threshold:** if all four \(\theta_i(\ell_0)=X\) (rank-one-excited worst case), \(E\Rightarrow15f(X)\le D_*\iff X\le x_{\rm nec}:=f^{-1}(D_*/15)=0.000486854994155\ldots\). Thus the single-time sufficient boundary is within \(x_{\rm nec}-\eta_*=1.1857154\times10^{-7}\) (\(0.024\%\) relative) of the necessary boundary. The maximum possible single-time slack in \(D\)-units is \(5.3668\times10^{-5}\) (exact simplex maximum at vertex allocation to the weight-one torus; rigorous bound \(5.4066\times10^{-5}\)).
- **Full-gap FVC optimum:** \(\Theta e^{-m\tau}\le\eta_*\iff\tau\ge m^{-1}(\log\Theta+\log C_{\rm opt})\), \(C_{\rm opt}=1/\eta_*=2054.5000405515\ldots\), \(\log C_{\rm opt}=7.62778780806\ldots\). report/Smith use \(2055\); the gain is \(2055/C_{\rm opt}=1.00024336\ldots\).
- **Flux-version split threshold:** \(\Theta e^{-m_0\tau_0}+\Phi e^{-\Delta\tau_f}\le\eta_*\) (uniform); for multiplicity \(t_f=0,\Phi=M\), \(\Theta e^{-m_0\tau_0}+M e^{-\ell_0\Delta}\le\eta_*\). This is the single inequality replacing separate crude bounds.
- **Twist-ratio thresholds (SU(2), \(M=8\)):**
  * If all nontrivial twists \(r_i(k)\ge r_{\rm all}\), then \(q_i\le q_{\rm all}:=7(1-r_{\rm all})/(1+7r_{\rm all})\); setting \(q_{\rm all}=\eta_*\) gives \(r_{\rm all}=(7-\eta_*)/(7(1+\eta_*))=0.999444000428\ldots\). So \(r_i(k)\ge0.9994440005\) for all \(k\ne e\) suffices (with zero-flux control) in the twist version of (2.8).
  * If \(q_i\le\eta_*\), then each \(r_i(k)\ge(1-\eta_*)/(1+\eta_*)=0.999027000749\ldots\) (single-twist worst case, weaker than \(r_{\rm all}\)).
  * Necessary from \(E\): \(r_i(k)\ge0.9981751815\) for \(i=0\) (the \(t_0\) bound), so there is a genuine gap between necessary and sufficient twist thresholds: \(0.9981751815<0.9990270007<0.9994440004\).
- **High-temperature/short-time thresholds:** \(s_m:=\eta_*^{2^{-m}}\):
  \[
  s_3=0.3854000181,\quad s_4=0.6208059424,\quad s_5=0.7879123951,\quad s_6=0.8876442954.
  \]
  Compare E_ROUTES Prop. 4.43's \((0.37,0.60,0.78)\). For \(m=5\), \(s_5^{32}=\eta_*\) exactly, and \(32\log(1/s_5)=\log(1/\eta_*)=7.627787808\).

---

## 4. Checks: strong coupling and exact 2D/3D gauge examples

### 4.1 Strong-coupling checks

**Fixed-finite-torus strong-coupling lemma (`PROVED`, E_ROUTES §5.1).** For a fixed finite lattice of spacing \(a\) and admissible box, \(D(\beta)=16\log Z_\beta(S)-\log Z_\beta(2S)\) is real analytic in \(\beta\in\mathbb R\), \(D(0)=0\), and for every \(\varepsilon>0\) there is \(\beta_*(a,S,\varepsilon)>0\) with \(D(\beta)\le\varepsilon\) for \(0\le\beta\le\beta_*\). At \(\beta=0\) the transfer operator is rank one, \(\theta_i\equiv0\), all \(b_i=0\). For small \(\beta>0\), the fixed-torus transfer operator is close to rank one; hence all FVC data hold with \(\ell_0\) fixed and very large lattice gaps. This is **not** Smith's weak-coupling tuning: along Smith's exact-shooting family \(\beta_N(h)\ge e^{20}/2\to\infty\) (E_ROUTES §3.3), so strong-coupling expansions only supply a landing zone at small bare \(\beta_W\), not a proof of FVC/E at the target coupling (crossover wall). This is `QUOTE`/`PROVED-CONDITIONAL` context, not a proof of \(E\).

**Exact strong-coupling/weak-coupling checks.**

- **0+1D SU(2) heat-kernel toy** (`PROVED` finite model, numerical table): \(\mathcal H=L^2(\mathrm{Cl}(SU(2)))\), \(T\chi_j=e^{-\kappa j(j+1)}\chi_j\), centre twist \((-1)^{2j}\), \(n=1\). This is a genuine SU(2)-centre positive transfer operator (not 4D). As \(\kappa\to\infty\) (strong coupling/large lattice gap):
  \[
  \begin{array}{c|ccccc}
  \kappa & 0.2 & 1 & 2 & 5 & 10 & 20\\ \hline
  \theta=Z-1 & 2.641 & 0.6339 & 0.2420 & 0.02356 & 5.531\times10^{-4} & 3.059\times10^{-7}\\
  b=2\log Z-\log Z(2\kappa\text{-trace}) & 1.650 & 0.7652 & 0.3845 & 0.04603 & 0.001106 & 6.118\times10^{-7}\\
  f(\theta) & - & 0.6441 & 0.3765 & 0.04602 & 0.001105 & 6.118\times10^{-7}\\
  2\log(1+\theta) & 2.584 & 0.9819 & 0.4335 & 0.04658 & 0.001106 & 6.118\times10^{-7}\\
  \text{single-bracket }b\le2/137? & \text{no} & \text{no} & \text{no} & \text{no} & \textbf{yes} & \textbf{yes}
  \end{array}
  \]
  The inequality \(f(\theta)\le b\le2\log(1+\theta)\) is visible; for \(\kappa=20\), \(f\) and \(b\) agree to \(10^{-13}\). At \(\kappa=10\), the single-bracket threshold is passed, and \(D\to0\) as \(\kappa\to\infty\).
- **2D exact \(\mathbb Z_2\) at strong coupling:** with \(x=\sigma n^2=-n^2\log\tanh\beta\), \(\beta\to0\) gives \(x\to\infty\), \(D\to0\), \(r=\tanh(x/2)\to1\), \(\theta=e^{-x}\to0\). E.g. \(n=2,\beta=0.2\): \(x=6.4906\), \(D=0.006066<2/137\); \(x=10\): \(D=1.816\times10^{-4}\); \(x=20\): \(D=8.24\times10^{-9}\). The exact formula and thresholds are in §4.2. At fixed box and weak bare coupling \(\beta\to\infty\), \(x\to0\) and \(D\to3\log2=2.079\gg2/137\) although the exact area law holds at every finite \(\beta\) (`COUNTEREXAMPLE` to area-law-only sufficiency).
- **2D SU(2) heat-kernel at large \(x\):** \(x=10\) gives \(D_2=1.816\times10^{-4}\), \(x=20\) even smaller; both \(E\)-like conditions and FVC hold with margin, with gaps \(S\Delta_{\rm flux}=x\), \(S\Delta_0=8x/3\).

### 4.2 Exact two-dimensional gauge examples

#### 4.2.1 2D \(\mathbb Z_2\) gauge (`PROVED` exact formula; numerical roots)

On an \(n\times n\) torus with \(t=\tanh\beta=e^{-\sigma}\) and \(x=\sigma n^2\):
\[
Z=(4\cosh\beta)^{n^2}(1+t^{n^2}),\qquad
D(x)=4\log(1+e^{-x})-\log(1+e^{-4x}),
\]
\[
D(x)=2f(e^{-x})+f(e^{-2x})\quad\text{exactly},\qquad
r(x)=\tanh(x/2),\quad z=0,\quad \varphi=e^{-x},\quad q=e^{-x}.
\]
Here the zero-flux trace is \(z=0\) (no neutral excitation on the 1D spatial torus), the nonzero-flux trace is \(\varphi=e^{-x}\), and the rank-two transfer operator has one excited eigenvalue, so the purity lower bound \(f\) is saturated: \(b_0=f(e^{-x})\), \(b_1=f(e^{-2x})\). Roots:
\[
D(x)\le2/137\iff x\ge x_D=5.6113027216\ldots,
\]
\[
\text{single-time sufficient envelope }4\log(1+e^{-x})+2\log(1+e^{-2x})\le2/137
\iff x\ge x_{\rm suff}=5.6131325220\ldots,
\]
and \(x_{\rm nec}=x_D\) (because \(f\) is saturated). The sufficient single-time threshold is only \(0.0018298\) (0.033%) above the exact threshold. At \(x_D\): \(D=0.01459854\), \(r=0.99271403\), \(\theta=e^{-x}=0.003656303\), \(f(\theta)=0.007285902\), \(2\log(1+\theta)=0.007299270\). Table:

\[
\begin{array}{c|cccccc}
x & 2 & 4 & 5 & 5.61 & 6 & 10\\ \hline
D(x) & 0.50738 & 0.07260 & 0.02686 & 0.0146175 & 0.0099027 & 1.81596\times10^{-4}\\
r(x) & 0.76159 & 0.96403 & 0.98661 & 0.992705 & 0.995055 & 0.999909\\
\theta=e^{-x} & 0.13534 & 0.01832 & 0.006738 & 0.003661 & 0.002479 & 4.54\times10^{-5}
\end{array}
\]

#### 4.2.2 2D SU(2) heat-kernel gauge (`PROVED` formulas; numerical roots)

With \(x=\sigma S^2\), \(Z(x)=\sum_{m\ge0}e^{-x m(m+2)/3}\), \(D_2(x)=4\log Z(x)-\log Z(4x)\), \(r(x)=Z_{\rm tw}(x)/Z(x)\), \(Q-1=Z_{\rm odd}/Z_{\rm even}\), \(S\Delta_{\rm flux}=x\), \(S\Delta_0=8x/3\), multiplicity one in each parity sector. Exact thresholds:
\[
D_2(x)\le2/137\iff x\ge x_D=5.6113894823\ldots,
\]
\[
r(x)\ge\sqrt{2e^{-1/137}-1}\ \text{(necessary)}\iff x\ge x_r=5.6094625150\ldots,
\]
\[
Q-1\le f^{-1}(1/137)\ \text{(necessary)}\iff x\ge x_Q=5.6094625150\ldots,
\]
\[
\text{zero-flux trace }f(\theta_0)\le1/137\iff x\ge x_{\rm gap0}=2.1035485673\ldots
\]
Single-time envelopes for \(D_2=2b(x)+b(2x)\):
\[
x_{\rm nec}^{\rm single}=5.6113891640\ldots\le x_D=5.6113894823\ldots\le x_{\rm suff}^{\rm single}=5.6132187030\ldots.
\]
The exact threshold sits between the necessary and sufficient single-time boundaries with relative width \(3.26\times10^{-4}\) (0.033%). At \(x_D\): \(D_2=0.0145985401\), \(D_{\rm suff}=0.0146252726\) (excess \(2.67\times10^{-5}\)), \(D_{\rm nec}=0.0145985355\) (deficit \(4.6\times10^{-9}\)), \(r=0.992714666\), \(Q-1=0.003655985\), \(\theta_0=3.172\times10^{-7}\), \(\theta_{\rm tot}=0.003656303\), \(S\Delta_0=14.9637\), \(S\Delta_{\rm flux}=5.61139\). The flux/twist necessary threshold \(x\ge5.60946\) has a nonempty window \(5.60946\le x<5.61139\) where the twist/flux bound holds but \(E_2\) fails (`PROVED` numerical roots; `COUNTEREXAMPLE` to twist necessity sufficiency); zero-flux gap alone requires only \(x\ge2.10355\). Table:

\[
\begin{array}{c|cccccc}
x & 2 & 4 & 5 & 5.61 & 7 & 10\\ \hline
D_2(x) & 0.52451 & 0.07269 & 0.02687 & 0.0146188 & 0.0036459 & 1.81596\times10^{-4}\\
r(x) & 0.76253 & 0.96403 & 0.98661 & 0.992705 & 0.998178 & 0.999909\\
Q-1 & 0.13473 & 0.018315 & 0.006738 & 0.003661 & 0.0009119 & 4.54\times10^{-5}\\
\theta_0 & 4.83\times10^{-3} & 2.33\times10^{-5} & 1.62\times10^{-6} & 3.18\times10^{-7} & 7.8\times10^{-9} & 2.6\times10^{-12}
\end{array}
\]

**Product neutral counterexample (`COUNTEREXAMPLE`).** Tensor a gauge factor with an exact area law and large \(x\) (e.g. 2D \(\mathbb Z_2\) at \(x=10\), \(D_{\rm gauge}=1.816\times10^{-4}\)) with a neutral factor with trace \(1+N\rho^n\). If the same neutral factor appears on all four brackets, \(D_{\rm tot}=15b_{\rm neutral}+D_{\rm gauge}\), \(b_{\rm neutral}=2\log(1+N\rho)-\log(1+N\rho^2)\). With \(\rho=0.99\), \(N=1,10,100,1000\) gives \(b_{\rm neutral}=0.693,2.398,4.615,6.909\) and \(D_{\rm tot}=10.40,35.97,69.23,103.63\gg2/137\). All Wilson loops in the gauge factor keep the exact area law. This shows no data formulated only through Wilson loops/twists can imply \(E\) in a product class; for pure SU(2) the absence of such a neutral factor is a dynamical mass-gap/thermal input.

### 4.3 Exact \(2+1\)D \(\mathbb Z_2\) gauge transfer matrices (`PROVED` finite matrices; numerical eigenvalues)

Using the exact gauge-invariant cycle-basis transfer matrix \(T=D^{1/2}KD^{1/2}\) on \(2\times2\) and \(2\times3\) spatial tori (dimensions \(32,128\); report construction, reproduced in `checks.py`; all eigenvalues checked nonnegative), we evaluate \(b_{\rm full}\), \(b_{\rm zero}\), \(z,\varphi,\theta,q,r_x,r_y\) and gaps at \(\beta=0.2\) (confined), \(0.6\) (near crossover), \(0.8\), \(1.5\) (deconfined). Selected \(2\times3\), \(n=4\) rows (gaps multiplied by \(n=4\) are box-time gaps; single-bracket threshold \(2/137\)):

\[
\begin{array}{c|ccccccccc}
\beta & \theta & z & \varphi & q & r_x,r_y & n\Delta_0 & n\Delta_{\rm flux}^{(1,0),(0,1),(1,1)} & b_{\rm full} & b_{\rm zero}\\ \hline
0.2 & 7.245\times10^{-6} & 5.8\times10^{-11} & 7.245\times10^{-6} & 7.245\times10^{-6} & 0.999986,\ 1.000000 & 24.819 & 12.624,\ 19.358,\ 29.292 & 1.449\times10^{-5} & 1.16\times10^{-10}\\
0.6 & 0.19407 & 7.749\times10^{-4} & 0.19330 & 0.19315 & 0.70765,\ 0.95276 & 7.2447 & 1.810,\ 3.982,\ 4.664 & 0.32790 & 0.001549\\
0.8 & 1.27536 & 2.098\times10^{-4} & 1.27515 & 1.27488 & 0.13003,\ 0.53641 & 8.5996 & 0.2909,\ 1.254,\ 1.419 & 1.1143 & 4.19\times10^{-4}\\
1.5 & 2.87935 & 6.49\times10^{-10} & 2.87935 & 2.87935 & 0.001018,\ 0.03004 & 22.698 & 0.002066,\ 0.06012,\ 0.06213 & 1.38539 & 1.30\times10^{-9}
\end{array}
\]

And on \(2\times2\), \(n=2,4\): \(\beta=0.2\): \(b_{\rm full}(2)=0.0124286<2/137\) (\(b_{\rm zero}=2.87\times10^{-5}\)), \(b_{\rm full}(4)=1.9665\times10^{-5}<2/137\) (\(b_{\rm zero}=1.01\times10^{-10}\)); \(\beta=1.5\): \(b_{\rm full}(2)=1.38617\), \(b_{\rm full}(4)=1.38549\gg2/137\), \(b_{\rm zero}(4)=5.15\times10^{-10}\). These match report's table (e.g. \(2\times3\) \(b_{\rm full}(4)=0.3279,1.1143,1.38539\); \(b_{\rm zero}(4)=1.2\times10^{-10},1.3\times10^{-9}\)).

Reading (finite-dimensional exact; numerical eigenvalues):
- **Confined phase \(\beta=0.2\):** all FVC/single-time criteria pass by huge margin; \(b_{\rm full}\) lies between \(f(\theta)\) and \(2\log(1+\theta)\) (e.g. \(1.449\times10^{-5}\approx f(\theta)=1.44894\times10^{-5}\)); gaps scale approximately with homology cycle length; twist ratios \(\to1\).
- **Near crossover \(\beta=0.6,n=4\):** both gaps are positive (\(n\Delta_0=7.245\), shortest flux gap \(1.810\)) and twist ratios are not small (\(0.708,0.953\)), yet \(b_{\rm full}=0.3279>2/137\) because the thermal trace \(\theta=0.194\) is not small; \(f(\theta)=0.3178\le b_{\rm full}\le0.3547=2\log(1+\theta)\). This is a concrete finite-matrix instance of "gaps alone do not imply \(E\)": the box time is not large enough in gap units.
- **Deconfined phase \(\beta=1.5,n=4\):** zero-sector purity is tiny (\(b_{\rm zero}=1.3\times10^{-9}\)) and zero-sector trace is tiny, but four nearly degenerate flux sectors give \(\theta\to3\), \(q\to3\), \(b_{\rm full}\to\log4=1.385>2/137\); twist ratios \(\to0\). This is the flux-degeneracy counterexample to zero-flux-only sufficiency, and the flux multiplicity effect.
- **Deconfined \(\beta=0.8,n=4\):** \(b_{\rm full}=1.114>2/137\), \(q=1.275\), flux gaps at box time \(0.29,1.25,1.42\) small, twist ratios \(0.13,0.54\); intermediate behavior.

### 4.4 What the checks establish and do not establish

- `PROVED`: all algebraic identities, sharp inequalities, thresholds, and counterexample formulas; exact finite-dimensional 2D/3D transfer matrix spectra are numerically diagonalized (double precision) and satisfy all algebraic inequalities to \(10^{-12}\) where tested.
- Not claimed: the 2D/3D models are low-dimensional toy/testbeds, not the 4D SU(2) weak-coupling Wilson measure at Smith's \(\beta_N(h)\). The checks verify that the theorem's constants are tight on exact models where \(E\)-like thresholds are computable, and that the logical counterexamples are realized by genuine positive reflection-positive transfer matrices/gauge models. They do not supply the missing uniform weak-coupling FVC inputs.

---

## 5. The single weakest sufficient condition to attack

### 5.1 Definition and optimal constants (`PROVED` implication; `OPEN` to verify)

For \(m\ge1\) let
\[
\eta_*:=e^{1/2055}-1=0.0004867364226\ldots,\qquad
s_m:=\eta_*^{\,2^{-m}}.
\]
Define condition **S1\(_m\)**:

> There exist an admissible \(\ell_0\in2M_{\rm B}\mathbb N\) with \(n=\ell_0/a_N\) a multiple of \(2^m\) for all \(N\ge K\) (e.g. multiply an admissible side by \(2^m\)), and \(K\ge1\), such that for all \(N\ge K\) and all four tori \(i=0,1,2,3\),
> \[
> \theta_i^{(N)}\!\left(\frac{\ell_0}{2^m}\right)\le s_m. \tag{S1_m}
> \]

The sharp symmetric constants are
\[
s_3=0.3854000181,\qquad s_4=0.6208059424,\qquad s_5=0.7879123951,\qquad s_6=0.8876442954,
\]
which slightly weaken E_ROUTES Prop. 4.43's sufficient pairs \((m,s)=(3,0.37),(4,0.60),(5,0.78)\) obtained from the cruder trace bound \(D\le30s^{2^m}\).

### 5.2 Proof that S1\(_5\) implies \(E\) and the full-gap FVC (`PROVED`)

Assume S1\(_5\) with \(s_5\). For each \(i\), write \(a_j:=\lambda_j^{n/32}\in[0,1]\). Then
\[
\theta_i(\ell_0)=\sum_j\lambda_j^n=\sum_ja_j^{32}\le\Bigl(\sum_ja_j\Bigr)^{32}=\theta_i(\ell_0/32)^{32}\le s_5^{32}=\eta_*.
\]
By Theorem 2.1(b), \(b_i\le2\log(1+\theta_i(\ell_0))\le2\log(1+\eta_*)\), so
\[
D_N(h;\ell_0)=\sum_iw_ib_i\le 30\log(1+\eta_*)=\frac{2}{137}.
\]
Hence \(E\) holds on \(\ell_0\). Moreover:
- **Full-gap FVC:** \(\theta_i(\ell_0)\le\eta_*\) gives every excited energy \(E_j\ge\ell_0^{-1}\log(1/\eta_*)=7.627787808/\ell_0=:m_*\); taking \(\ell_{\rm ref}=\ell_0/32\) and \(\Theta=s_5\), one has
  \[
  \Theta e^{-m_*(\ell_0-\ell_{\rm ref})}=s_5\exp\!\Bigl[-\frac{31}{32}\cdot32\log(1/s_5)\Bigr]=s_5^{32}=\eta_*,
  \]
  exactly the optimal boundary (2.12). So S1\(_5\Rightarrow\) FVC of Corollary 2.3 with \(m=m_*,\ell_{\rm ref}=\ell_0/32,\Theta=s_5\).
- **Split FVC:** The full-gap FVC just derived implies the split FVC criterion (2.8) whenever the separate neutral and flux upper bounds are summed into a valid total-trace bound; in particular S1\(_5\) directly gives the exact total-trace bound \(\theta_i(\ell_0)\le\eta_*\), which is the single-time form (2.2) with \(X_i=\eta_*\). Separate worst-case bounds \(z_i\le\eta_*\), \(\varphi_i\le\eta_*\) can lose at most a factor \(2\) near simultaneous saturation; this is exactly the distinction between the sufficient split envelope (2.8) and the exact single-time trace form of Theorem 2.1.
- **Strict weakness (`COUNTEREXAMPLE` to the reverse implication).** Full-gap FVC does not imply S1\(_5\). Take \(L\ge2\) neutral excited modes all at energy \(E\) with \(e^{-\ell_0E}=\eta_*/L\), and no flux states. Then \(\Delta_i=E\), \(\theta_i(0)=L\), and the full-gap FVC holds with \(\ell_{\rm ref}=0\), \(\Theta=L\), \(m=E\), because \(\Theta e^{-m(\ell_0-0)}=L(\eta_*/L)=\eta_*\). But at time \(\ell_0/32\), \(\theta_i(\ell_0/32)=L e^{-E\ell_0/32}=L(\eta_*/L)^{1/32}=s_5L^{31/32}>s_5\) for \(L\ge2\). Thus FVC holds while S1\(_5\) fails (a positive neutral spectrum in the actual-type transfer class). Hence S1\(_5\) is strictly weaker than full-gap FVC.

- **Hierarchy among S1\(_m\):** Since \(s_{m+1}^2=s_m\) and for \(a_j\in[0,1]\), \(\theta(2t)\le\theta(t)^2\) (in fact \(\theta(t)=\sum(\lambda^{t})^{?}\le(\sum\lambda^{t/2})^2\)), S1\(_{m+1}\Rightarrow\) S1\(_m\). Thus m=5 is strictly weaker than m=3,4. Formally m=6,7,... are weaker still (\(s_m\to1\)); however, at fixed physical time \(\ell_0/2^m\to0\) as \(m\to\infty\), the UV excited trace \(\theta_{\rm tot}(\ell_0/2^m)\) grows with the lattice dimension/cutoff, so very large m is not a plausible uniform target. Among the values used in Smith/E_ROUTES (\(m=3,4,5\)), **m=5 with \(s_5=0.7879123951\)** is the weakest, and it allows the largest trace (78.8% of the allowed single-time excitation budget at 1/32 of the box time).

### 5.3 Why this is the single weakest sufficient condition to attack

Comparing logical strength:

1. S1\(_5\) is a **single** uniform bound on the total excited traces \(\theta_i\) at the shortest time \(\ell_0/32\) on the four tori. It assumes no separate zero-flux gap, no flux gap, no flux multiplicity, no twist ratio, and no thermal reference-time pair. All of those are consequences of it (via trace doubling and gap bounds), not hypotheses.
2. It implies both FVC packages of §2: the full-gap \(+\) thermal package (exact boundary \(m_*=7.6277878/\ell_0,\ell_{\rm ref}=\ell_0/32,\Theta=s_5\)) and the split/neutral flux package whenever those are formulated with the exact single-time trace bound. Conversely, full-gap FVC does not imply S1\(_5\) (many-mode example above); the split package with separate \(z,\varphi\) bounds is weaker than the exact trace criterion but also does not imply S1\(_5\).
3. It is therefore the weakest sufficient condition among all deterministic conditions proved here that do not already assume \(E\) or its equivalent two-time purity. Its remaining gap is purely the weak-coupling dynamical verification of one family of trace bounds at 1/32 of the box time.

**Status of S1\(_5\) for actual SU(2) along Smith's tuning: `CONJECTURE` / OPEN.** No known theorem proves it; it is a cutoff-uniform short-time many-body trace bound for the four-dimensional weak-coupling Wilson transfer matrix, essentially the crossover/mass-gap difficulty in compressed form. It is weaker than the full FVC and has a large numerical allowance (\(0.788\)), but still requires nonperturbative control beyond Bałaban's \(g\le e^{-10}\) regime. (For \(m\to\infty\) the threshold approaches 1, but the time \(\ell_0/2^m\to0\) makes the trace UV-dominated and uniformity in \(N\) harder; m=5 is the weakest of the explicit Smith/E_ROUTES thresholds with a plausible uniform bound.)

---

## 6. Status summary, relation to Smith \(E\) and report

**Proved here (deterministic, for actual Wilson transfer matrices):**
- Exact single-time/two-time purity characterization and sharp sandwich (Thm 2.1).
- Sharp FVC criterion in flux/multiplicity and twist forms, with exact uniform and per-torus constants (Thm 2.2, Cor 2.3); optimal \(C_{\rm opt}=2054.50004055\ldots\) replacing 2055.
- Sharp necessary consequences of \(E\): \(t_i\), gap bounds, twist bounds; flux gap \(8.944419\) (improving \(8.943506\)) (Thm 2.4).
- \(E\Rightarrow\) FVC on dyadic box \(2^j\ell_0\) for \(j\ge12\), including the anisotropic half-time rows (Thm 2.5, using Smith Lemma 10.75 proof Step 5).
- Minimality theorem and counterexample table: no proper subset of the four ingredient types suffices; exact counterexamples from finite positive blocks, 2D/3D gauge theories and product neutral sectors (Thm 2.6, §4).
- Exact checks on 2D \(\mathbb Z_2\), 2D SU(2) heat-kernel, 3D \(\mathbb Z_2\) transfer matrices and strong-coupling limits; sharp single-time envelope tight to \(0.03\%\) in 2D.
- Optimal short-time thresholds \(s_m\), proof S1\(_5\Rightarrow E\) and S1\(_5\Rightarrow\) full-gap FVC (plus counterexample FVC \(\nRightarrow\) S1\(_5\)).

**Not proved / open:**
- Any uniform-in-\(N\) FVC/gap/thermal/twist/short-time input for the actual 4D SU(2) (or general compact simple) Wilson measure along Smith's exact-shooting tuning \(\beta_N(h)\ge e^{20}/2\). This is the crossover/IR problem; all our deterministic implications are conditional on such an input (or on \(E\)).
- Strong-coupling cluster expansions (Osterwalder-Seiler, SZZ, etc.) apply at small bare \(\beta_W\) and fixed lattice spacing; no continuation to \(\beta_N(h)\) is known. Our strong-coupling checks only verify the small-\(\beta\)/fixed-torus landing behavior.
- Relation \(\Delta_{\rm flux}=\sigma_W\ell_0(1+o(1))\) in 4D remains **CONJECTURE**; our theorem uses the rigorous finite-volume flux gap \(\Delta_{\rm flux}\), not a string-tension identification.
- Exact equivalence of \(E\) with FVC on the *same* box (without dyadic dilation) is not proved; FVC \(\Rightarrow E\) on the same box, and \(E\Rightarrow\) FVC on scaled boxes \(2^j\ell_0\) (\(j\ge12\)) is proved. S1\(_5\) is a same-box sufficient condition.

**Relation to report FVC (4.1).** report's package (four tori, full gap \(m\), total thermal trace \(\Theta\) at \(\ell_{\rm ref}<\ell_0\), \(\ell_0\ge\ell_{\rm ref}+m^{-1}\log(2055\Theta)\)) is the special case \(m_i\ge m,\Theta_i\le\Theta\) of Corollary 2.3; our exact threshold replaces 2055 by \(C_{\rm opt}=2054.50004055\ldots\) and the exact inequality is \(30\log(1+\Theta e^{-m\tau})\le2/137\), not merely the linear sufficient bound \(30\Theta e^{-m\tau}\le2/137\). Theorem 2.2 strictly generalizes it by splitting neutral and flux sectors and by allowing either flux gap/multiplicity or twist ratios; Theorem 2.4 sharpens its necessary constants; Theorem 2.5 repairs the implicit anisotropic-torus step in E\(\Rightarrow\)FVC with explicit \(j\ge12\).

---

## 7. Files and reproducibility

All files in `[internal archive]`:

- `FVC_THEOREM.md` - this note.
- `checks.py` - pure Python 3 stdlib, deterministic; computes §3 constants, 2D SU(2) and 2D \(\mathbb Z_2\) thresholds/tables, exact 3D \(\mathbb Z_2\) transfer matrices (2×2, 2×3) and strong-coupling 0+1D SU(2) toy.
- `checks.out` - JSON output of `python3 checks.py` (~860 lines, <1 s).

---

## Appendix A - Quick constant card

| Quantity | Value | Status |
|---|---:|---|
| \(D_*=2/137\) | 0.0145985401459854 | `QUOTE` |
| \(t_0=f^{-1}(1/548)\) | 0.000913242517156 | `PROVED` algebra |
| \(r_{\min}^{(0)}=\sqrt{2e^{-1/548}-1}\) | 0.998175181468 | `PROVED` |
| \(\ell_0\Delta_0^{(0)}\ge\log(1/t_0)\) | 6.99850908596 | `PROVED` |
| \(\ell_0\Delta_{\rm flux}^{(0)}\ge\log(7/t_0)\) | 8.94441923502 | `PROVED` (sharpened) |
| report flux gap \(\log(7/(t_0(1+t_0)))\) | 8.94350640925 | `PROVED` (weaker) |
| \(\eta_*=e^{1/2055}-1\) | 0.000486736422615 | `PROVED` algebra |
| \(C_{\rm opt}=1/\eta_*\) | 2054.50004055 | `PROVED` optimal |
| \(x_{\rm nec}^{\rm uniform}=f^{-1}(2/2055)\) | 0.000486854994155 | `PROVED` |
| uniform single-time slack | \(1.1857\times10^{-7}\) (0.024%) | `PROVED` |
| \(r_{\rm all}\) (SU(2), all twists, \(q\le\eta_*\)) | 0.999444000428 | `PROVED` |
| \(r_{\rm single}=(1-\eta_*)/(1+\eta_*)\) | 0.999027000749 | `PROVED` |
| \(s_5=\eta_*^{1/32}\) | 0.787912395126 | `PROVED` optimal |
| \(m_{\rm phys}\) from S1\(_5\) (coefficient of \(1/\ell_0\)) | 7.62778780806 | `PROVED` |
| 2D SU(2) \(x_D\) | 5.61138948229 | numerical root |
| 2D SU(2) \(x_{\rm gap0}\) (zero-flux gap alone) | 2.10354856261 | numerical root |
| 2D SU(2) \(x_{\rm suff}^{\rm single}/x_{\rm nec}^{\rm single}\) | 5.613218703 / 5.611389164 | numerical root |
| 2D \(\mathbb Z_2\) \(x_D\) / \(x_{\rm suff}^{\rm single}\) | 5.611302722 / 5.613132522 | numerical root |
| 3D \(\mathbb Z_2\) 2×3, \(\beta=0.2,n=4\) \(b_{\rm full}\) | \(1.449\times10^{-5}<2/137\) | exact finite matrix |
| 3D \(\mathbb Z_2\) 2×3, \(\beta=1.5,n=4\) \(b_{\rm full}\) / \(b_{\rm zero}\) | 1.38539 / \(1.30\times10^{-9}\) | exact finite matrix |
| dyadic \(j_{\min}\) for anisotropic full FVC | 12 | `PROVED` (Smith Step 5) |

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
