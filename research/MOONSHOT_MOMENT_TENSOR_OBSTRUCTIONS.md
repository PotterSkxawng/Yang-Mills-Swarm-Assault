# Moonshot Red-Team 3: finite-moment bootstrap ambiguity and exact single-plaquette Schmidt obstruction

**Campaign C25 (moonshot alternate frameworks), adversarial/red-team role X3.** Two independent framework tests: (1) transfer-matrix/bootstrap finite-moment data; (2) exact tensor-network flattening spectrum of the actual SU(2) Wilson plaquette tensor. Companion reproducible code: `checks.py` → `checks.log` (pure Python 3 stdlib, exact `Fraction` arithmetic; all assertions pass).

## 0. Findings

1. **Finite-moment transfer-matrix bootstrap no-go.** For every finite \(K\ge 2\) there exist two finite-dimensional reflection-positive transfer systems whose Euclidean autocorrelation moments agree through order \(K\),
   \[
   C_\mu(t)=C_\nu(t)=\sum_i w_i z_i^t,\qquad t=0,\ldots,K,
   \]
   yet \(\mu\) has a positive-weight zero-energy excitation at transfer eigenvalue \(z=1\) (no gap), while \(\nu\) has all excited transfer eigenvalues in \([1/2,1-1/(2K+2)]\) (mass gap at least \(\log((2K+2)/(2K+1))>0\)). All weights and nodes are rational. Hence no bootstrap certificate using only a finite list of moments, truncated Hankel/localizing matrices, and the universal support bound \(0\le z\le 1\) can prove a positive spectral gap. Explicit \(K=2\) rational pair: \(\nu=(0,4,4,2)/10\) on \(z=(1,5/6,2/3,1/2)\) versus \(\mu=(1,1,7,1)/10\) on the same ordered nodes; both have \((m_0,m_1,m_2)=(1,7/10,91/180)\), \(\nu\) gap \(\ge\log(6/5)\), \(\mu\) has a zero-energy atom of weight \(1/10\).

2. **Exact Schmidt spectrum of the single-plaquette SU(2) Wilson tensor.** With \(w_\beta(U)=e^{\beta\cos\theta}\) (the same single-plaquette normalization as the character-flow literature), consider \(K_\beta(A,B)=w_\beta(AB)\) for \(A,B\in SU(2)\). Its Hilbert-Schmidt singular values are
   \[
   s_j(\beta)=\frac{2}{\beta}I_{2j+1}(\beta),\qquad j=0,\tfrac12,1,\ldots,
   \]
   each with multiplicity \((2j+1)^2\), and the 2\(|\)2 flattening rank is infinite for every \(\beta>0\). Certified rational interval arithmetic at \(\beta=11/5=2.2\) gives: every rank-\(D\) flattening with \(D\le 77\) has \(L^2\) error \(>10^{-2}\); \(D\le 135\) has \(L^2\) error \(>10^{-3}\); \(D\le 201\) has \(L^2\) error \(>10^{-4}\). Since \(L^\infty\) error bounds \(L^2\) error, the same lower bounds hold for uniform approximation. This is an exact local obstruction to finite-bond-dimension tensor networks on one actual SU(2) Wilson plaquette.

3. **Boundary of validity.** Finding 1 concerns the transfer-matrix/bootstrap class that uses only finitely many autocorrelation moments; it is not a refutation of bootstraps that add an independent analytic tail or a direct Hamiltonian/reflection-positivity estimate. Finding 2 is local on one plaquette; it does not rule out approximate tensor networks with growing bond dimension or make any claim about the infinite-volume mass gap. Neither finding proves or refutes the actual 4D SU(2) Wilson mass gap.

## 1. Theorem 1: exact finite-moment ambiguity (proof)

Let \(K\ge 2\), \(L=K+1\), \(M=2L\), and define rational nodes
\[
z_i:=1-\frac{i}{M}=\frac{M-i}{M}\in[\tfrac12,1],\qquad i=0,\ldots,L.
\]
Set
\[
\sigma_i:=(-1)^i\binom{L}{i},\qquad
\nu_i:=\begin{cases}0,&i=0,\\[2pt]\binom{L}{i}+1,&1\le i\le L,\end{cases}
\qquad
\mu_i:=\nu_i+\sigma_i.
\]
Then all \(\mu_i,\nu_i\ge0\), \(\mu_0=1\), \(\mu_i\) is \(1\) for odd \(i\ge1\) and \(2\binom{L}{i}+1\) for even \(i\ge2\), all \(\nu_i>0\) for \(i\ge1\), and
\[
\sum_{i=0}^L\nu_i=\sum_{i=0}^L\mu_i=2^L-1+L=:Z.
\]
For every \(k=0,\ldots,L-1=K\),
\[
\sum_{i=0}^L\mu_i z_i^k-\sum_{i=0}^L\nu_i z_i^k
=\sum_{i=0}^L(-1)^i\binom{L}{i}\Bigl(1-\frac{i}{M}\Bigr)^k=0,
\]
because \(i\mapsto(1-i/M)^k\) is a polynomial in \(i\) of degree \(k<L\) and the \(L\)-th finite difference annihilates it. At \(k=L\) the difference is nonzero (e.g. \(K=2\): \(1/36\), \(K=3\): \(3/512\), \(K=4\): \(3/2500\); all verified exactly). Thus the normalized probability measures
\[
\widehat\nu:=\frac1Z\sum_{i=1}^L\nu_i\delta_{z_i},
\qquad
\widehat\mu:=\frac1Z\sum_{i=0}^L\mu_i\delta_{z_i}
\]
have identical moments \(m_k=\int z^k\,d\widehat\nu(z)=\int z^k\,d\widehat\mu(z)\) for \(k=0,\ldots,K\), but \(\widehat\mu(\{1\})=\mu_0/Z=1/Z>0\) whereas \(\max\operatorname{supp}\widehat\nu=1-1/(2L)<1\).

**Reflection-positive transfer realization.** Take a finite-dimensional Hilbert space with orthonormal basis \(|\Omega\rangle\) and \(|i\rangle\) for the support nodes, define the positive self-adjoint transfer matrix
\[
T|\Omega\rangle=|\Omega\rangle,\qquad T|i\rangle=z_i|i\rangle,
\]
and define the Hermitian observable \(O\) by \(O|\Omega\rangle=\sum_i\sqrt{w_i}|i\rangle\), \(O|i\rangle=\sqrt{w_i}|\Omega\rangle\), where \(w_i\) are the normalized weights (\(w_i=\nu_i/Z\) or \(\mu_i/Z\)). Then
\[
\langle\Omega|O\,T^t O|\Omega\rangle=\sum_i w_i z_i^t=m_t,\qquad t=0,1,2,\ldots
\]
In the Hamiltonian convention \(H=-\log T\ge0\), the spectral measure of \(O\) for \(\nu\) is supported on energies \(E_i=-\log z_i\ge\log(2L/(2L-1))>0\) (positive gap), while for \(\mu\) it has an energy-zero atom of weight \(1/Z>0\) (no gap). Reflection positivity holds because \(T\succeq0\) is a positive self-adjoint transfer operator in a Euclidean 1D system. The \(\nu\)- and \(\mu\)-systems have identical truncated moment data of order \(K\), so every polynomial inequality/Hankel or localizing matrix condition of degree \(\le K\) is identical for both.

Explicit rational certificates from `checks.log`:

| \(K\) | nodes \(z_i\) | \(\nu_i\) (unnormalized) | \(\mu_i\) (unnormalized) | shared \(m_1,\ldots,m_K\) | gap of \(\nu\) / massless atom of \(\mu\) |
|---:|---|---|---|---|---|
| 2 | \(1,\frac56,\frac23,\frac12\) | \(0,4,4,2\) | \(1,1,7,1\) | \(\frac7{10},\frac{91}{180}\) | \(\ge\log\frac65\) / \(1/10\) at \(z=1\) |
| 3 | \(1,\frac78,\frac34,\frac58,\frac12\) | \(0,5,7,5,2\) | \(1,1,13,1,3\) | \(\frac{55}{76},\frac{327}{608},\frac{995}{2432}\) | \(\ge\log\frac87\) / \(1/19\) at \(z=1\) |
| 4 | \(1,\frac9{10},\frac45,\frac7{10},\frac35,\frac12\) | \(0,6,11,11,6,2\) | \(1,1,21,1,11,1\) | \(\frac{53}{72},\frac{133}{240},\frac{613}{1440},\frac{39953}{120000}\) | \(\ge\log\frac{10}{9}\) / \(1/36\) at \(z=1\) |

All totals are \(Z=10,19,36\). For \(K=2\), \(L=3\), one checks directly \(4(5/6)+4(2/3)+2(1/2)=7=1(5/6)+7(2/3)+1(1/2)\) and \(4(25/36)+4(4/9)+2(1/4)=91/18=1+25/36+7(4/9)+1/4\). Thus the \(K=2\) pair is an explicit exact counterexample to any positive-gap inference from \((m_0,m_1,m_2)\) alone.

**Consequence for a bootstrap floor.** If a method accepts only a finite moment list and competes all positive measures on \(0\le z\le1\) against it, it cannot output a gap lower bound \(\Delta>0\): the pair \((\widehat\mu,\widehat\nu)\) gives the same feasible set and same truncated moment matrices, and \(\widehat\mu\) has gap \(0\). Any repair must add an independent input that fixes the tail or spectral density (e.g. an explicit strong-coupling/cluster tail bound, a direct Hamiltonian variational bound, or an exact-RG error bound), not merely positivity of more moment matrices of the same finite order.

## 2. Proposition 2: exact single-plaquette Wilson Schmidt spectrum (proof and certificate)

Let \(w_\beta(U)=\exp(\beta\cos\theta)\) for \(U=\operatorname{diag}(e^{i\theta},e^{-i\theta})\in SU(2)\), with characters \(\chi_j\), dimension \(d_j=2j+1\), and Peter-Weyl expansion \(w_\beta=\sum_{j\ge0}a_j(\beta)\chi_j\). From \(I_{2j}-I_{2j+2}=2(2j+1)I_{2j+1}/\beta\),
\[
a_j(\beta)=\frac{2(2j+1)}{\beta}I_{2j+1}(\beta)>0.
\]
For the local plaquette tensor \(T(U_1,U_2,U_3,U_4)=w_\beta(U_1U_2U_3U_4)\), group \(A=U_1U_2\), \(B=U_3U_4\). The kernel \(K_\beta(A,B)=w_\beta(AB)\) expands by Schur orthogonality as
\[
K_\beta(A,B)=\sum_{j,m,n}\frac{a_j(\beta)}{d_j}\,\phi_{j,mn}(A)\,\phi_{j,nm}(B),
\qquad \phi_{j,mn}(U)=\sqrt{d_j}\,\rho_j(U)_{mn},
\]
with \(\{\phi_{j,mn}\}\) orthonormal in \(L^2(SU(2),dU)\). Since the pullback \(L^2(SU(2))\to L^2(SU(2)^2)\) \((A\mapsto A=U_1U_2)\) is isometric, the nonzero singular values across the \(\{U_1,U_2\}\mid\{U_3,U_4\}\) flattening are exactly
\[
s_j(\beta)=\frac{a_j(\beta)}{d_j}=\frac{2}{\beta}I_{2j+1}(\beta),
\quad\text{multiplicity }d_j^2=(2j+1)^2.
\]
All \(I_n(\beta)>0\) for \(\beta>0\), so \(s_j>0\) for every \(j\) and the exact flattening rank is infinite. The squared Hilbert-Schmidt norm is \(\sum_j d_j^2 s_j^2=\sum_j a_j^2\approx6.3846460625\) at \(\beta=11/5\).

For any rank-\(D\) approximation, the squared \(L^2\) error is at least the sum of the omitted singular-value squares. `checks.py` computes rational lower/upper bounds for every \(I_n(11/5)\) by the positive Taylor series plus geometric majorant, and bounds the spin tail \(j>15\) using \(I_n(x)\le e^{x^2/4}(x/2)^n/n!\). The certified output is:

| required accuracy \(\varepsilon\) in \(L^2\) (hence also \(L^\infty\)) | any flattening rank \(D\le\) fails | certified tail lower bound at \(D_{\rm fail}+1\) |
|---:|---:|---:|
| \(10^{-2}\) | \(77\) | \(9.99436\times10^{-5}\) at \(D=78\) |
| \(10^{-3}\) | \(135\) | \(8.66039\times10^{-7}\) at \(D=136\) |
| \(10^{-4}\) | \(201\) | \(9.751\times10^{-9}\) at \(D=202\) |

The singular blocks at \(\beta=11/5\) begin \(s_0=1.740086\), \(s_{1/2}=0.808233\) (mult. \(4\)), \(s_1=0.270571\) (mult. \(9\)), \(s_{3/2}=0.070314\) (mult. \(16\)), \(s_2=0.014885\) (mult. \(25\)), \(s_{5/2}=0.002654\) (mult. \(36\)); intervals are disjoint, certifying the decreasing ordering. Thus a single-bond tensor-network cut must have bond dimension \(D\ge78\) for \(10^{-2}\) \(L^2\) accuracy on one plaquette, \(D\ge136\) for \(10^{-3}\), \(D\ge202\) for \(10^{-4}\) (for \(m\) cut bonds, \(D^m\) must meet the same bound). Exact representation needs \(D=\infty\). This complements the tail-rank estimates of earlier report and the fixed-truncation positivity obstruction of earlier report: positivity/accuracy cannot be inferred from a finite spin cutoff or finite bond dimension without a controlled tail.

## 3. Red-team audit, boundary cases, and consumer bridge

- **What is killed.** (i) Any transfer-matrix/bootstrap argument that treats the first \(K\) Wilson-loop/time moments as sufficient for a positive spectral-gap lower bound; (ii) exact finite-rank tensor network representations of a single plaquette Wilson weight; and (iii) finite-\(D\) error claims below the rank thresholds at \(\beta=2.2\). The K=2 rational pair is a mandatory regression test for bootstrap code: a solver that returns a positive gap from \((m_0,m_1,m_2)\) is unsound.
- **What is not killed.** (i) Bootstraps that include an independent tail analyticity/strong-coupling bound or solve the full moment problem with an exact representation; (ii) approximate tensor networks with growing \(D\), where the table gives a quantitative lower bound rather than a no-go; (iii) actual 4D SU(2) Wilson gap/confinement statements. The finite-dimensional transfer systems in Theorem 1 are elementary reflection-positive models, not gauge theories; the theorem isolates the logical insufficiency of finite moment data, not a property of SU(2) Wilson.
- **Consumer bridge.** For C02/C05 transfer-spectrum bootstraps and any C25 transfer-matrix-bootstrap attempt: require the independent tail/Hamiltonian input as a named hypothesis; use the K=2 example as a negative test. For C21/tensor-network routes: use \(D\ge78,136,202\) at \(\beta=2.2\) as benchmark lower bounds on the cut dimension for \(10^{-2},10^{-3},10^{-4}\) local accuracy, and note that exact finite-\(D\) representation is impossible. No actual-Wilson gap estimate follows.
- **Reproducibility.** Run `python3 checks.py`; expected final line `ALL CHECKS PASSED`; Section A checks exact rational identities and Section B certifies all singular-value intervals and rank lower bounds.

## 4. Labels

- Theorem 1 (finite-moment transfer ambiguity, all \(K\ge2\) and explicit rational pairs): **COUNTEREXAMPLE** (reflection-positive transfer systems / finite-moment bootstrap class).
- Proposition 2 (exact Schmidt spectrum and infinite flattening rank): **PROVED**.
- Rank lower bounds \(D\ge78,136,202\) at \(\beta=11/5\): **PROVED** by exact rational interval computation in `checks.py` (decimal displays NUMERICAL).
- Actual 4D SU(2) Wilson mass gap and all top-tier/a candidate result targets: **OPEN**.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
