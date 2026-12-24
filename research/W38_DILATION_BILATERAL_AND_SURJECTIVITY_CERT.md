# report - E3 Certified Computation: corrected one-sided surjectivity, bilateral inverse-weight theorem, exact finite-window certificates, and endpoint-tower audit

**Slot:** report (Campaign C20, Computation/Certification 3) · **Wave:** report
**Scope:** dilation defect operator \(T f_j=16f_j-f_{j+1}\), arbitrary positive weights, finite-window exact matrices, log-loss endpoint, coexistence/tent towers, and the \((UPT)\Rightarrow(R_0)\Rightarrow E\) bridge audit.
**Labels (strict):** `PROVED`, `PROVED-CONDITIONAL`, `PROOF SKETCH WITH GAPS`, `NUMERICAL`, `COUNTEREXAMPLE`, `OPEN`. All actual 4D SU(2) Wilson statements remain `OPEN`; no Clay/top-tier/a breakthrough claim.

---

## 0. Verdict at a glance

1. **Erratum/counterexample to report Theorem 1(b) and report Theorem A(c) wording (`COUNTEREXAMPLE`, `PROVED`).** report states "\(K_q(w)=\infty\Rightarrow T_q\) is not surjective" and report says bijective is "equivalently onto". Both are false for general positive weights. On the one-sided ray \(j\ge0\) with \(q=2\) and weight \(w_j=32^j\) (\(p=5\)), \(K(w)=\infty\), yet \(T\) is bounded (\(\|T\|=48\)), has nonzero kernel \(\mathrm{span}\{16^j\}\), and is **surjective** with exact right-inverse norm \(1/16\):
   \[
   (Rg)_j=-\sum_{l=0}^{j-1}16^{\,j-1-l}g_l,\qquad f_0=0,\qquad T R=I.
   \]
   More generally, for every power weight \(w_j=2^{pj}\), \(p>4\), \(T\) is bounded, surjective and non-injective with exact right-inverse norm \(1/(2^p-16)\). The statements "\(T\) bijective with bounded inverse \(\iff K(w)<\infty\)" survive; only the "onto" equivalence/divergence claim fails.
2. **Exact corrected one-sided theorem (`PROVED`).** For \(w_j=16^j a_j>0\), \(j\ge0\), with \(T\) bounded (\(M=\sup_j w_{j+1}/w_j<\infty\), \(\|T\|=16+M\)):
   - \(\ker T=\mathrm{span}\{16^j\}\); \(T\) injective \(\iff\inf_j a_j=0\).
   - \(T\) bijective with bounded inverse \(\iff K_+:=16K(w)=\sup_j a_j^{-1}\sum_{m\ge0}a_{j+m}<\infty\) (exact inverse norm \(K(w)=K_+/16\)).
   - \(T\) surjective \(\iff K_+<\infty\) **or** \(K_-:=\sup_{j\ge1}a_j^{-1}\sum_{l=0}^{j-1}a_l<\infty\) (backward branch with exact right-inverse norm \(K_-/16\)). The two branches are mutually exclusive; \(K_-<\infty\) implies \(\inf_j a_j>0\), hence a one-dimensional kernel and surjective non-injective \(T\).
3. **Bilateral inverse-weight theorem (`PROVED`, new).** On the two-sided orbit \(j\in\mathbb Z\), \(w_j=16^j a_j\), \(M=\sup_{j\in\mathbb Z}w_{j+1}/w_j<\infty\), \(\|T\|=16+M\), define
   \[
   K_+^{\mathbb Z}:=\sup_{j\in\mathbb Z}\frac1{a_j}\sum_{m\ge0}a_{j+m},\qquad
   K_-^{\mathbb Z}:=\sup_{j\in\mathbb Z}\frac1{a_j}\sum_{m\ge1}a_{j-m}.
   \]
   Then \(T:X_w\to X_w\) is bijective with bounded inverse \(\iff K_+^{\mathbb Z}<\infty\) or \(K_-^{\mathbb Z}<\infty\); the two conditions are mutually exclusive and give exact inverse norms \(K_\pm^{\mathbb Z}/16\), via forward and backward series respectively. In particular on \(\mathbb Z\) the pure power weights \(w_j=2^{pj}\) are invertible for **every** \(p\ne4\), with exact norm \(1/|16-2^p|\) (forward branch for \(p<4\), backward branch for \(p>4\)), while \(p=4\) has kernel and is not surjective. This corrects the incomplete report remark "the two-sided orbit has the same constants" (false for \(p>4\)): there \(K_+=\infty\) but the backward branch is bounded.
4. **Finite-window/truncation non-uniformity certified (`PROVED` finite algebra + `NUMERICAL` exact Fractions).** On \(T_J\) (indices \(0,\dots,J\), Dirichlet \(f_{J+1}=0\)) one has \(\det T_J=16^{J+1}\) and \((T_J^{-1})_{j\ell}=16^{-(\ell-j+1)}\mathbf 1_{\ell\ge j}\); weighted row sums are \((1-(2^p/16)^L)/(16-2^p)\) for \(p<4\), \(L/16\) at \(p=4\), and \(((2^p/16)^L-1)/(2^p-16)\) for \(p>4\). For \(p>4\) the finite-window forward inverse norm blows up exponentially in \(L\), even though the infinite one-sided \(T\) has bounded backward right inverse and the bilateral \(T\) has bounded inverse norm \(1/(2^p-16)\). Thus finite-window Dirichlet inverses do not converge to the infinite/bilateral inverse at the endpoint or in the supercritical branch (certified exact Fraction table for \(J\le6\), \(p\le5\)).
5. **Endpoint/tower certificates (`PROVED` rational / high-precision Decimal).** Exact checks certify: sharp constants \(17,18,20,24,32\) and \(1/15,1/14,1/12,1/8\); \(p=4\) log-loss exact telescoping \(T(16^j/(16(j+1)))=16^j/((j+1)(j+2))\) for \(j\le40\); rational intervals for \(\zeta(2)/16,\zeta(3)/16,\zeta(4)/16\); coexistence tower \(\Delta=\log(2/(1+e^{-2}))=0.5662191695169728\ldots\), \(J=16\Delta-\log2=8.3663595317116196\ldots\), exact H_vol room \(4j_r\ge19r/10\); log-tent uniform defect constant \(C_0=8192/25\) and peak residual blow-up \(3^{K/2}\) at even \(K\); tent tower universal defect constant \(16\) with residual ratio \(L_K/2\).
6. **Bridge/consumer audit (`PROVED-CONDITIONAL` on open Wilson inputs; all actual-Wilson inputs `OPEN`).** Under canonical subtraction, the one-sided \(p<4\) equivalence \((R_p^D)\Leftrightarrow(R_p)\) with constants \(16+2^p\) and \(1/(16-2^p)\) is confirmed; the \(p=0\) constants are \(17\) and \(1/15\) (round trip \(17/15\)). \((UPT)\Rightarrow(R_0)\Rightarrow(R_0^D)\) with constants \(C_0=C_{\rm poly}A_0\), \(C_0^D=17C_0\), and \((UPT)\Rightarrow E\) remain conditional on the open uniform all-torus polymer-tail hypothesis. The coexistence/tent towers show \((R_0)\) is not implied by positivity/RP/locality/exact-RG alone, while \((R_0)\) does not imply \(E\) (`log2 > 2/137` witness) and two-box \((CB0)\) does not imply \((R_0)\). Actual Wilson \((R_p)\), \((UPT)\), \((CB0)/(CB1)\), \(E\), and mass gap remain `OPEN`.

---

## 1. Corrected one-sided surjectivity dichotomy and counterexample

Let \(w_j=16^j a_j>0\) for \(j\ge0\), \(X_w=\{f:\|f\|_w=\sup_j|f_j|/w_j<\infty\}\), and \((Tf)_j=16f_j-f_{j+1}\). Assume \(T:X_w\to X_w\) is bounded; \(M:=\sup_j w_{j+1}/w_j<\infty\), and \(\|T\|=16+M\) (alternating extremal \(f_j=(-1)^jw_j\)). Define
\[
K_+:=\sup_{j\ge0}\frac1{a_j}\sum_{m\ge0}a_{j+m},\qquad
K_-:=\sup_{j\ge1}\frac1{a_j}\sum_{l=0}^{j-1}a_l,\qquad K(w):=\frac{1}{16}K_+.
\]

> **Theorem 1 (one-sided classification; `PROVED`).**
> 1. \(\ker T=\mathrm{span}\{16^j\}\); \(T\) is injective iff \(\inf_j a_j=0\).
> 2. If \(K_+<\infty\), then \(T\) is bijective with \((T^{-1}g)_j=\sum_{m\ge0}16^{-(m+1)}g_{j+m}\), exact norm \(K(w)=K_+/16\), and \(a_j\to0\).
> 3. If \(K_-<\infty\), then \(K_+=\infty\), \(\inf_j a_j>0\), and \(T\) is surjective with bounded right inverse \(Rg_j=-\sum_{l=0}^{j-1}16^{j-1-l}g_l\), \(\|R\|=K_-/16\); in particular \(T\) is not injective.
> 4. \(T\) is surjective iff \(K_+<\infty\) or \(K_-<\infty\).

**Proof.**
(1) \(Tf=0\Rightarrow f_j=16^jf_0\); membership in \(X_w\) is \(\sup_j1/a_j<\infty\iff\inf_j a_j>0\).

(2) Absolute convergence and the bound \(\sum_m16^{-(m+1)}|g_{j+m}|/w_j\le\|g\|_w K(w)\) give boundedness and norm \(\le K(w)\); \(g=w\) attains \(K(w)\). Injectivity follows because \(K_+<\infty\) at \(j=0\) forces \(a_m\to0\); telescoping gives \(T(T^{-1}g)=g\). Also \(T\) bounded is automatic from \(K_+\): \(w_{j+1}/w_j=16a_{j+1}/a_j\le16K_+\).

(3) \(K_-<\infty\) gives \(S_j:=\sum_{l<j}a_l\le K_-a_j\); hence \(a_j\ge S_j/K_-\) and \(S_{j+1}=S_j+a_j\ge(1+1/K_-)S_j\), so \(S_j\) grows exponentially and \(\inf_j a_j>0\). Direct telescoping \(16Rg_j-Rg_{j+1}=g_j\) gives \(TR=I\); the weighted row sum of \(R\) is \((1/16a_j)\sum_{l<j}a_l\le K_-/16\), attained asymptotically by \(g=w\). The row of the forward series for \(g=w\) is \(\sum_{m\le L}16^{-(m+1)}a_{j+m}/a_j\); since \(a\) grows at least exponentially, this diverges, so \(K_+=\infty\).

(4) Sufficiency is (2)-(3). Conversely suppose \(T\) bounded surjective.
- If \(\inf_j a_j=0\), (1) gives injectivity; bounded surjective+injective gives bounded inverse (open mapping). For \(g\) supported on \([j,j+M]\) with \(g_l=w_l\), uniqueness plus \(a_{l_n}\to0\) along a subsequence forces the homogeneous tail to vanish, and the backward recurrence gives \(f_j=\sum_{m=0}^M16^{-(m+1)}w_{j+m}\); hence \((1/16)\sum_{m=0}^M a_{j+m}/a_j=|f_j|/w_j\le\|T^{-1}\|\). Letting \(M\to\infty\) gives \(K_+\le16\|T^{-1}\|\).
- If \(\inf_j a_j>0\), then \(\ker T\ne0\) by (1). Since the kernel is one-dimensional and closed, a bounded right inverse \(R\) with \((Rg)_0=0\) exists (modify any bounded right inverse by subtracting a bounded scalar functional times the bounded kernel vector \(16^j\)); then \(T R=I\). Evaluating at \(g=w\) and using \((Rw)_0=0\) gives \((Rw)_j=-\sum_{l=0}^{j-1}16^{j-1-l}w_l\), so \(|(Rw)_j|/w_j=(1/16a_j)\sum_{l<j}a_l\le\|R\|\); letting \(j\to\infty\) gives \(K_-\le16\|R\|<\infty\). ∎

**Immediate counterexample (`COUNTEREXAMPLE` to report Thm 1(b)).** Take \(w_j=32^j\), \(j\ge0\) (\(a_j=2^j\), \(p=5\)). Then \(M=32\), \(\|T\|=48\), \(K_+=\sum_{m\ge0}2^m=\infty\), but \(K_-=\sup_{j\ge1}(2^j-1)/2^j=1/2<\infty\). Thus \(T\) is bounded, surjective, non-injective with \(\ker T=\mathrm{span}\{16^j\}\) and right-inverse norm \(1/16\). The exact identities \(T(Rg)=g\) (13-point deterministic rational \(g\)) and \(|Rg_j|/w_j\le\|g\|_w/16\) are verified in `checks.py` S1; also the finite-window forward row sums \((2^{L+1}-1)/16\) diverge.

For power weights \(w_j=2^{pj}\) one-sided:
\[
\begin{array}{c|c|c|c}
p & \text{regime} & \text{forward/inverse} & \text{one-sided inverse branch}\\ \hline
0\le p<4 & \text{bijective} & 16+2^p,\;1/(16-2^p) & \text{forward}\\
p=4 & \text{non-injective, non-surjective} & K_+=K_-=\infty & \text{none}\\
p>4 & \text{surjective, non-injective} & 16+2^p,\;\text{right inv. }1/(2^p-16) & \text{backward}
\end{array}
\]
The report wording "(equiv onto)" and its proof step inferring \(a_j\to0\) from surjectivity fail on this counterexample; the surviving statement "bijective with bounded inverse \(\iff K(w)<\infty\)" is correct (and follows from the test-vector argument in report/278 or Theorem 1(2),(4)).

---

## 2. Bilateral (two-sided) exact inverse theorem

Now index \(j\in\mathbb Z\), \(w_j=16^ja_j>0\), \(X_w=\{f:\sup_{j\in\mathbb Z}|f_j|/w_j<\infty\}\), \((Tf)_j=16f_j-f_{j+1}\). Assume \(T\) bounded: \(M=\sup_{j\in\mathbb Z}w_{j+1}/w_j<\infty\), \(\|T\|=16+M\).

> **Theorem 2 (bilateral inverse criterion; `PROVED`).** With \(K_+^{\mathbb Z},K_-^{\mathbb Z}\) as in §0, the following are equivalent:
> (a) \(T\) is bijective with bounded inverse;
> (b) \(K_+^{\mathbb Z}<\infty\) or \(K_-^{\mathbb Z}<\infty\).
> If \(K_+^{\mathbb Z}<\infty\), \((T^{-1}g)_j=\sum_{m\ge0}16^{-(m+1)}g_{j+m}\) and \(\|T^{-1}\|=K_+^{\mathbb Z}/16\). If \(K_-^{\mathbb Z}<\infty\), \((T^{-1}g)_j=-\sum_{m\ge1}16^{m-1}g_{j-m}\) and \(\|T^{-1}\|=K_-^{\mathbb Z}/16\). The two conditions are mutually exclusive and each implies \(\inf_{j\in\mathbb Z}a_j=0\).

**Proof.**
Sufficiency and norm equalities: for \(K_+^{\mathbb Z}<\infty\), the forward series converges absolutely with \(|(T^{-1}g)_j|/w_j\le K_+^{\mathbb Z}\|g\|_w/16\), telescopes to \(g\), and \(K_+^{\mathbb Z}<\infty\) for fixed \(j\) forces \(a_{j+m}\to0\) as \(m\to+\infty\), so \(\inf a=0\); hence \(\ker T=0\) and \(T^{-1}\) is the shown series, norm attained by \(g=w\). The backward branch is the exact analogue: \(f_j=-\sum_{m\ge1}16^{m-1}g_{j-m}\), bound \(K_-^{\mathbb Z}/16\), norm attained by \(g=w\), and convergence at fixed \(j\) forces \(a_{j-m}\to0\) as \(m\to\infty\), hence \(\inf a=0\).

Mutual exclusivity: if \(K_+^{\mathbb Z}<\infty\), then for every \(k\) and \(j<k\), the term \(a_k/a_j\) is at most the \(j\)-row sum \(\le K_+^{\mathbb Z}\), so \(a_j\ge a_k/K_+^{\mathbb Z}\) for all \(j\le k\); at \(j=k\), \(K_-^{\mathbb Z}\) is bounded below by \(\sum_{m\ge1}a_{k-m}/a_k\), which diverges because infinitely many indices \(k-m\to-\infty\) have \(a_{k-m}\ge a_k/K_+^{\mathbb Z}>0\). Thus \(K_-^{\mathbb Z}=\infty\). Symmetrically \(K_-^{\mathbb Z}<\infty\Rightarrow K_+^{\mathbb Z}=\infty\).

Necessity: assume \(T\) bounded bijective, inverse \(S=T^{-1}\). Then \(\inf_{\mathbb Z}a=0\). Put \(L_+=\liminf_{j\to+\infty}a_j\), \(L_-=\liminf_{j\to-\infty}a_j\). If both \(L_+>0,L_->0\), then \(\inf a>0\) (finite middle bounded away from 0), contradicting injectivity. If \(L_+=L_-=0\), take \(g\) supported at \(k\) with \(g_k=w_k\); a solution \(f\) has \(f_j=c_+16^j\) for \(j>k\) and \(c_-16^j\) for \(j<k\); boundedness against subsequences \(a_j\to0\) in both tails forces \(c_+=c_-=0\), then the recurrence at \(k-1\) and \(k\) forces \(f_k=0\) and \(0=g_k\), contradiction. If \(L_+=0\) and \(L_->0\), compactly supported \(g\) has homogeneous right tail zero (\(c_+=0\) since \(a_j\to0\) along a right subsequence); forward recurrence gives, for \(g\) supported on \([j,j+M]\) with \(g_l=w_l\), \((1/16)\sum_{m=0}^M a_{j+m}/a_j=|f_j|/w_j\le\|S\|\); letting \(M\to\infty\) yields \(K_+^{\mathbb Z}\le16\|S\|\). The case \(L_->0,L_+=0\) is symmetric, giving \(K_-^{\mathbb Z}\le16\|S\|\). ∎

**Power-weight corollary (`PROVED`).** On \(j\in\mathbb Z\), \(w_j=2^{pj}\), \(a_j=(2^p/16)^j\):
\[
K_+^{\mathbb Z}=\frac{16}{16-2^p},\quad K_-^{\mathbb Z}=\infty,\quad \|T^{-1}\|=\frac1{16-2^p}\quad(p<4);
\]
\[
K_+^{\mathbb Z}=K_-^{\mathbb Z}=\infty\quad(p=4),\quad \ker T=\mathrm{span}\{16^j\};
\]
\[
K_+^{\mathbb Z}=\infty,\quad K_-^{\mathbb Z}=\frac{16}{2^p-16},\quad \|T^{-1}\|=\frac1{2^p-16}\quad(p>4).
\]
Thus \(T\) is bijective for all \(p\ne4\) on the two-sided orbit, with inverse norm \(1/|16-2^p|\); report's remark "the two-sided orbit has the same constants" (interpreted as the one-sided \(K(w)\) classification) fails for \(p>4\), where the bounded inverse is the backward series, not the forward series. Exact Fraction checks in `checks.py` S2 verify the geometric sums, kernel membership, and boundedness.

**Finite-window boundary artifact (certified).** On the finite window \([-J,J]\) with Dirichlet boundaries, \(T_J^{-1}\) is upper triangular with entries \(16^{-(\ell-j+1)}\); the forward row sum at \(j=0\) is \((1-(2^p/16)^{J+1})/(16-2^p)\) for \(p<4\), \((J+1)/16\) at \(p=4\), and \(((2^p/16)^{J+1}-1)/(2^p-16)\) for \(p>4\). For \(p>4\) it grows exponentially in \(J\), although the infinite backward inverse is bounded by \(1/(2^p-16)\). Hence Dirichlet truncations are not a valid way to certify either the endpoint \(p=4\) or the \(p>4\) branch; the left/right boundary condition selects the wrong branch. `checks.py` S2 verifies exact values for \(J=2,4,6\), \(p=3,4,5\).

---

## 3. Certified arithmetic, finite matrices, and log-loss endpoint

- **Finite \(T_J\) certificate (`PROVED`).** Exact `Fraction` matrices for \(J=0,\dots,6\) verify \(T_JT_J^{-1}=I\), \(\det T_J=16^{J+1}\), and every weighted row sum identity for \(p=0,\dots,5\) (`checks.py` S0; 100+ assertions). The three regimes \(p<4\), \(p=4\), \(p>4\) are exact rational identities.
- **Exact sharp constants (`PROVED`).** \(p=0,1,2,3,4\): forward \(17,18,20,24,32\); inverse \(1/15,1/14,1/12,1/8,\infty\); round trips \(17/15,9/7,5/3,3\) (`checks.py` S5).
- **Log-loss exact rational certificate (`PROVED`).** For all \(0\le j\le40\),
  \(16\cdot\frac{16^j}{16(j+1)}-\frac{16^{j+1}}{16(j+2)}=\frac{16^j}{(j+1)(j+2)}\); hence the positive sequence \(g_j=16^j/((j+1)(j+2))\) inverts exactly to \(\rho_j=16^j/(16(j+1))\). This is the sharp one-log loss at \(\alpha=2\); all other \(\alpha>1\) have the asymptotic constant \(1/[16(\alpha-1)]\) (report/277/279, rechecked structurally).
- **Zeta intervals (`PROVED` rational bounds).** Using alternating eta series with exact rational tail bounds at depth 120/80/70: \(\zeta(2)\in[1.6449,1.6450]\), \(\zeta(3)\in[1.202054,1.202060]\), \(\zeta(4)\in[1.0823231,1.0823233]\) and hence \(\zeta(2)/16\approx0.102808\), \(\zeta(3)/16\approx0.0751285\), \(\zeta(4)/16\approx0.0676452\), matching the exact cross-weight norms of report.
- **Endpoint constants (`NUMERICAL` to 80 digits, exact rational exponents).** \(\Delta=\log(2/(1+e^{-2}))=0.5662191695169728\ldots\), \(J=16\Delta-\log2=15\Delta-\log(1+e^{-2})=8.3663595317116196\ldots\), \(g_*=\log(1+e^{-2})=0.1269280110429725\ldots\) (`checks.py` S4, 50-digit agreement and identities).
- **Tent/log-tent constants (`PROVED` rational).** Uniform log-tent bound \(C_0=1024/25\cdot8=8192/25=327.68\) uses only \(\log_2 3<8/5\) (\(3^5=243<256\)), the even bound \((8/3)^2<8\), and the odd bound \(3\); peak residual blow-up at even \(K=2,4,6\) is exactly \(3,9,27=3^{K/2}\). Tent slope supremum is exactly \(1\), residual peak ratio \(L_K/2\).

---

## 4. Coexistence/tent tower certification and non-uniformity

- **report/277 coexistence tower (`PROVED` abstract positive-partition algebra; not SU(2)).** With \(L=2,a=2,\upsilon=1/10\), \(j_r=\lceil19r/40\rceil\), \(4j_r\ge19r/10\) exact; exponents verified: \(p=3,K=50\): \(j_Kp-19K/10=-23\); \(p=19/5,K=500\): \(-228/5\); \(p=399/100,K=2000\): \(-19/2\). At \(s_{\max}(4)=59/40\), \(S_K=3^{19t}\), \(x_K=3^{-76t}\), \(S_K^4x_K=1\) exact at \(K=40,80,120\); any \(b(S_K)\to\infty\) closes endpoint defect, e.g. \(17/(1+28t/100)<1/10\) at \(t=1000\) with rational \(\log_2 3>7/5\) (actual bound \(28t\) is conservative from \(\log_2 3>1.4\); checks S3).
- **report/279 coexistence tower (`PROVED` algebra).** \(S_K=3^K\), \(u_K(2^jS_K)=R2^{4j}\) for \(j\le0\) gives residual ratio \(C_p^{\min}(K)=3^{(4-p)K}\) for \(p=0,1,2,3\), \((R_4)\) constant \(1\), \((R_4^D)\) constant \(16\), and \((UPT)\)-response ratio \(3^{4K}\); exact Fraction checks S4.
- **Tent tower (`PROVED` abstract).** \(h^{(k)}\) tent slope \(1\), universal \((R_4^D)\) constant \(16\), residual peak ratio \(L_K/2\) arbitrary; exact Fraction checks for \(K=1,2,3\). No finite-cutoff inverse constant is uniform at the endpoint: finite-window row sums at \(p=4\) grow as \(L/16\), and at \(p>4\) exponentially (Theorem 2 section). This is the certified finite-matrix expression of tower non-uniformity.

These are **abstract positive partition-function / two-state coexistence realizations** (physical low-temperature 4D Ising/Potts gauge realization is `PROOF SKETCH WITH GAPS` in prior work, not SU(2)). They show why positivity/RP/locality/exact-RG do not force subquartic bounds, why \((R_0)\) is the correct uniform bridge target, and why uniformity in \(K\) is essential.

---

## 5. Consumer bridge, separations, and actual-Wilson status

- **Canonical equivalence (`PROVED` conditional on canonical thermodynamic limits).** On a one-sided orbit and for \(p<4\), \((R_p)\Leftrightarrow(R_p^D)\) with sharp constants \(16+2^p\) (residual→defect) and \(1/(16-2^p)\) (defect→canonical residual). For \(p=0\): \(17\) and \(1/15\), product \(17/15\). The corrected Theorem 1 shows the equivalence is genuinely a \(K_+<\infty\) statement; at \(p=4\) both \(K_\pm=\infty\), finite-window inverses blow up, and the canonical range obstruction is exact; at \(p>4\) the one-sided operator is surjective non-injective and no canonical bounded inverse exists for the forward branch, while the bilateral operator is instead bijective via the backward branch-so any proof must state which orbit convention is used.
- **\((UPT)\Rightarrow(R_0)\Rightarrow E\) (`PROVED-CONDITIONAL`).** Under \((UPT)\), wrapping-polymer differentiation yields \(\|G_{K,W}-G_K\|_\infty\le C_{\rm poly}x_K\) uniformly in \(S\), hence \((R_0)\) with \(C_0=C_{\rm poly}A_0\); Theorem 1 at \(p=0\) gives \((R_0^D)\) with \(C_0^D=17C_0\); \((UPT)\) also gives \(E\) directly. No edge in this chain becomes unconditional for actual Wilson.
- **Separations (`PROVED` abstract).** `log2 > 2/137` (rational proof via \(\ln2>\text{atanh}(1/3)\) partial sum \(>69/100\) in S5) with \(Z_r=e^{\log2/15}\) gives \((R_0)\) with \(C_0=0\) but \(E\) fails; placing defect \(1/16\) on sides \(3^K\) gives \(E\) (and \((R_3),(R_4)\)) while \((R_0)\) fails once \(3^K>17C_0\) (exact at \(C_0=1,10,10^2,10^6\), \(K=3,5,7,16\)); two-box \((CB0)\) definitions on \((2,2,2,1),(2,2,2,2)\) do not control sides \(3^K\), so \((CB0)\) alone does not imply \((R_0)\).
- **External comparators (`QUOTE` only; no input).** rStation forced-Hessian threshold arithmetic \(K_{\rm inv}=9/7-8\beta_W>0\iff\beta_W<9/56>1/8=7/56\) is exact (`checks.py` S5); it is AI-generated, unrefereed, no explicit licence, fixed-spacing strong coupling, and far below the tuned weak-coupling scale \(\beta_N(h)\ge e^{20}/2\approx2.4\times10^8\). Balaban/Smith volume-exponential constants beat no subquartic weight; no external 4D weak-coupling \((R_p)\), \((UPT)\), or \(E\) input exists in the audited survey. No unlicensed material copied; credit to report/246/247/248/249/250, report/275/276/277/278/279, and external survey report as recorded in those reports.

---

## 6. Status ledger

| Item | Label | Locator |
|---|---|---|
| Corrected one-sided surjectivity dichotomy; \(w_j=32^j\) counterexample to report Thm 1(b) / report "onto" equivalence; exact backward right-inverse norm \(1/(2^p-16)\) for \(p>4\) | `PROVED` / `COUNTEREXAMPLE` | §1, Thm 1; checks S1 |
| Bilateral inverse theorem \(K_+^{\mathbb Z}<\infty\) or \(K_-^{\mathbb Z}<\infty\); exact norms; power \(p\ne4\) invertible with norm \(1/|16-2^p|\); p=4 kernel/non-surjective; erratum to "two-sided same constants" for p>4 | `PROVED` | §2, Thm 2; checks S2 |
| Finite-window exact matrices \(\det=16^{J+1}\), inverse entries, row sums; truncation non-uniformity at p=4 and p>4 | `PROVED` finite algebra / `NUMERICAL` exact Fraction table | §2-3; checks S0, S2 |
| Exact sharp constants \(17,18,20,24,32\), \(1/15,\dots,1/8\); log-loss telescoping; zeta intervals; tent/log-tent constants; tower exponents | `PROVED` rational / `NUMERICAL` 80-digit Decimal | §3-4; checks S3-S5 |
| Abstract coexistence/tent tower non-uniformity; \((UPT)\) needs K-uniform class; separations and bridge constants | `PROVED` abstract / `PROVED-CONDITIONAL` | §4-5; checks S4-S5 |
| Actual 4D SU(2) Wilson \((R_p)\), \((UPT)\), \((CB0)/(CB1)\), \(E\), mass gap | **OPEN** | none claimed |

*Reproducibility:* from this slot directory run `python3 checks.py > checks.log`; output ends `SUMMARY: PASS=436 FAIL=0`. Code uses `fractions.Fraction` and `decimal.Decimal` only. No shared files, other slots, or `public repository` were modified.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
