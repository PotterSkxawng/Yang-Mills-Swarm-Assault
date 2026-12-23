# report - Certified principal-box testbeds: 2D SU(2)/Q8 limits, repaired Schatten-to-trace lemma, and exact escape-boundary counterexamples

**Slot:** report (C03 E3, Computation/Certification 3) · **Wave:** report · **Date:** 2026-12-23
**Labels:** `PROVED`, `PROVED-CONDITIONAL`, `PROOF SKETCH WITH GAPS`, `NUMERICAL`, `COUNTEREXAMPLE`, `OPEN`; `ERRATUM` marks an audit correction. Every `PROVED` item below is exact arithmetic, finite/abstract positive-spectrum algebra, a 2D Wilson model, or a finite-group testbed; **no actual 4D SU(2) Wilson principal-tuning theorem or counterexample is claimed here.**

---

## 0. Verdict at a glance

1. **Actual 4D SU(2) Wilson status unchanged: `OPEN`.** Principal-tuned `(CTL)_s`, `(P)`, `(FV-LIM)`, `(RG-LIM)_s`, `(B_tun)`, Smith `E`, and mass gap remain open; no breakthrough claim is made.
2. **Certified 2D SU(2)/Z2 principal-box thresholds (`PROVED` 2D + certified intervals).** Outward-rounded Decimal intervals certify \(\delta=e^{1/8192}-1=1.220777633837710765...\times10^{-4}\), \(\log(1/\delta)=9.010852311502157306...\), and the two 2D thresholds
   \[
   s^*_{\mathbb Z_2}=2.1225989154221008...,\qquad s^*_{SU(2)}=2.1225989508054869...,\qquad
   s^*_{SU(2)}-s^*_{\mathbb Z_2}=3.538338608\times10^{-8}.
   \]
   Certified 2D SU(2) tuning intervals at \(N=4,8,16,32\): \(N^2/\beta_N=0.653216,0.663221,0.665800,0.666450\to2/3\). All previously printed report Opening-4 threshold decimals are verified.
3. **`ERRATUM` to `CTL_LIMIT` (3.10) (`PROVED`).** The claimed uniform lower bound \(E_j\ge c_\sigma j^2\) for all \(j\ge3,N\ge N_0\) is **false**. From the first-term lower and positive-series upper bounds for \(I_n\), for \(x=\beta/2,n=2j+1\),
   \[
   E_j=-2sN^2\log\frac{I_n}{I_1}\le2sN^2\Bigl[x^2+\log n!-(n-1)\log x\Bigr],
   \]
   whose ratio to \(j^2\) tends to \(0\) as \(j\to\infty\) at every fixed \(N\). Certified upper bounds for \(E_j/j^2\) drop to \(0.0410,0.1317,0.5625,13.01\) at \(j=10^4\) for \(N=4,8,16,32\), and to \(0.0001,0.0003,0.0011,0.0038\) at \(j=10^7\). The corrected factorial lower bound \(E_j\ge2sN^2[\log n!-(n-1)\log x-x^2]\) is positive for large \(j\) and supplies the large-\(j\) tail.
4. **Repaired Schatten-to-trace lemma (`PROVED`), fixing a proof gap in report.** If nondecreasing ordered eigenvalues \(0\le r_{K,j}\le1\) converge pointwise to \(r_j\), and \(\sup_K\sum_j r_{K,j}^p\le C_p<\infty\) for some \(p<t\), then
   \[
   \sum_{j>J}r_{K,j}^t\le C_p\left(\frac{C_p}{J}\right)^{(t-p)/p}\longrightarrow0
   \quad\text{uniformly in }K,
   \]
   hence \(\operatorname{Tr}R_K^t\to\operatorname{Tr}R_\infty^t\). Thus all-\(p>0\) uniform Schatten bounds plus Hilbert-Schmidt convergence imply all-\(t\) trace convergence (repairing report step (iv)). The bound is sharp: explicit strictly positive rational matrices \(R_K=P_{n_K}+K^{-2}(I-P_{n_K})\) with \(n_K=K^3+1\) satisfy \(\|R_K-P\|_{\rm HS}^2=1/K\to0\) and uniform Schatten-\(p\) bounds for every \(p\ge3/2\), yet \(\operatorname{Tr}_{\rm exc}R_K=K\to\infty\) and the \(t=3/2\) excited trace stays \(1\).
5. **Exact adjudication of the report `(P)` ambiguity (`PROVED`/`COUNTEREXAMPLE`).** Writing `(P)_ord` for ordered finite convergence of every fixed level and `(P)_strong := (CTL)_s ∧ (P)_ord`, one has `(P)_strong` ⇔ `(CTL)_s` plus infinitely many limit atoms. `(P)_ord` does **not** imply `(CTL)_s`: report's C4 simple-spectrum family has `E_{N,j}=j` for `j≤N` (so all fixed levels converge to `j`) and \(L_N(t)\to\infty\) for every \(t>0\) (verified exact lower log10 values 40.6→685.5 at \(t=1/2\), 38.2→676.6 at \(t=1\), 33.4→658.8 at \(t=2\) for \(N=10,20,40\)). Hence report Theorem 2.2(4) is correct only when its `(P)` includes no-weight-escape/tightness (`(P)_strong`); as written against its §1 ordered-convergence definition and its own C4 it is an `ERRATUM`. report Result 2, report Theorem 2.1, report Theorem 2.3, and report Theorem 3.1(d) state the consistent conditional form. A genuine 2D SU(2) Wilson example also realizes `(P)_ord` without `(CTL)`: \(\sigma_N=1/\log(N+1)\to0\) gives all fixed levels \(E_j\to0\) while every sector trace diverges for every \(t>0\).
6. **Exact all-\(L\) equivariance certified in nonabelian and 3D settings (`PROVED` finite/character tests).** For the nonabelian group \(Q_8\) with a rational positive class function \(f\), \(\hat f=(2,5/4,1/4,0,3/4)\), transfer eigenvalues \(\Lambda_\rho=|G|\hat f_\rho/d_\rho=(16,10,2,0,3)\) reproduce brute-force torus partition functions \(Z(1,1)=31\), \(Z(1,2)=Z(2,1)=369\) exactly, and satisfy sectorwise all-\(L\) equivariance for \(L=2,3,4\), \(S=1,2,3\), \(M=1,2\). For 3D \(\mathbb Z_2\) spatial tori, exact \(\mathbb F_2\) linear algebra verifies the aligned-plane twist intertwining \(Q_b(C_k^f U)=C_k^c Q_b(U)\) for all seven nontrivial \(k\in\mathbb Z_2^3\), \(L=2,3,4,5\), \(S=2,3\), and aligned planes \(c=0,1\). The odd-\(L\) restriction is indeed unnecessary for straight-path blocking.
7. **Vitali one-point sharpness (`COUNTEREXAMPLE`).** Uniform bounds at \(a\) plus convergence at a **single** \(t_0>a\) do not imply convergence elsewhere: \(\mu_A=\delta_0+\delta_1\) and \(\mu_B=2\delta_{a_0}\), \(a_0=\log(2/(1+e^{-1}))\in(0,1)\), have equal Laplace transforms at \(t=1\) (\(1+e^{-1}=1.3678794412...\)) and equal total mass, but differ at \(t=1/2\) (\(1.606531\) vs \(1.654013\)) and \(t=2\) (\(1.135335\) vs \(0.935547\)). An accumulation set in \(\operatorname{Re}z>a\), as in report Corollary 3.2, is necessary.
8. **Consumer bridge.** The repaired lemma gives a rigorous route `(ALIM-mod-C)+uniform Schatten-p for all p>0 ⇒ (CTL)_s`, with explicit tail constants; exact blocking transports `(SCH_p)` at coarse scale to `(SCH_{Lp})` at fine scale (`C_p^{coarse}=C_{Lp}^{fine}`). Sharpness shows a single-\(p\) bound cannot replace all-\(p>0\) for full `(CTL)_s`; the \(t>1\) analytic-interpolation route for `(B_tun)` remains valid. Actual 4D Wilson inputs stay `OPEN`.

---

## 1. Setting and exact definitions

Fix \(s>0\), lattice spacing \(a_N=1/N\), spatial lattice torus side \(2T_N\), \(T_N=\lfloor Ns\rfloor\), \(s_N=T_N/N\to s\), normalized Wilson transfer operator \(R_{N,s}=T_{(2T_N)^3}(\beta_N)/\|T\|\), \(H_{N,s}=-N\log R_{N,s}\ge0\) with centre decomposition \(e\in\mathbb Z_2^3\), ordered levels \(E_{e,j}^{(N,s)}\), excited traces \(L_{e,N}^{(s)}(t)=\sum_{j\ge j_e}e^{-tE_{e,j}^{(N,s)}}$, \(j_0=1\), \(j_{e\ne0}=0\). `(CTL)_s`: every \(L_{e,N}^{(s)}(t)\) converges finite for every \(e,t>0\). `(P)_ord`: for every fixed \(e,j\), \(E_{e,j}^{(N,s)}\to E_{e,j}^{(\infty,s)}<\infty\). `(B_tun)`: \(\exists s>0\,\exists N_0\,\forall N\ge N_0: X_N(s):=\log\operatorname{Tr}R_{N,s}^{T_N}\le c:=1/8192\). These are the inherited definitions of report, report, report, report/035/039.

For 2D pure SU(2) Wilson, the gauge-invariant spatial slice is class functions of one holonomy; transfer eigenvalues are \(e_j(\beta)^{2Ns}\) with \(e_j=2I_{2j+1}(\beta)/\beta\), \(j\in\tfrac12\mathbb N_0\), centre charge \((-1)^{2j}\). Tuning \(N^2[-\log(I_2(\beta_N)/I_1(\beta_N))]=\sigma\) gives \(E_{1/2}=2\sigma s\) exactly and \(E_j\to(8\sigma s/3)j(j+1)\).

---

## 2. Certified interval computation: constants and 2D thresholds

`checks.py` implements outward Decimal intervals (70-digit arithmetic, one-ulp expansion per operation) with positive-series tail bounds for \(I_n(\beta)\) and for \(e^c-1\), and bisection with interval residuals. Results (`S0`-`S1` in `checks.log`):

| Quantity | Certified value / interval | Status |
|---|---|---|
| \(c=2^{-13}\) | \(1/8192=1.220703125\times10^{-4}\) | exact |
| \(\delta=e^c-1\) | \(1.220777633837710765035...\times10^{-4}\) | interval contains; report value verified |
| \(L=\log(1/\delta)\) | \(9.010852311502157306091...\) | interval contains; report value verified |
| \(s^*_{\mathbb Z_2}\) | \(2.122598915422100807...\) | interval contains; matches report/037 |
| \(s^*_{SU(2)}\) | \(2.122598950805486883...\) | interval contains; report 9-digit \(2.122598951\) verified |
| gap | \(3.538338608\times10^{-8}\) | certified positive ordering |
| \(X_{SU(2)}(s^*)\) | encloses \(c\) | certified |
| \(X(s^*/\sqrt4;\sigma=4)\) | encloses \(c\) | scaling \(s^*(\sigma)=s^*(1)/\sqrt\sigma\) certified |
| \(\beta_4\) | \([24.49419250,24.49421539]\) | \(N^2/\beta\in[0.65321545,0.65321606]\) |
| \(\beta_8\) | \([96.49865112,96.49874268]\) | \(N^2/\beta\in[0.66322108,0.66322171]\) |
| \(\beta_{16}\) | \([384.49936523,384.49973145]\) | \(N^2/\beta\in[0.66580020,0.66580084]\) |
| \(\beta_{32}\) | \([1536.49892578,1536.50039062]\) | \(N^2/\beta\in[0.66644955,0.66645019]\) |

The exact 2D SU(2) trace is \(X_{\rm cont}(s)=\log\sum_{m\ge0}e^{-(2\sigma s^2/3)m(m+2)}\), \(m=2j\); the Z2 trace is \(\log(1+e^{-2\sigma s^2})=\log(1+\delta)\) at threshold. The certified calculations reproduce report/037/039 constants with no discrepancy; the small Z2-SU2 gap \(3.538\times10^{-8}\) comes from higher half-integer spin terms. The \(E_1(32),E_{3/2}(32)\) checks in `S1` are deliberately coarse interval-enclosure sanity checks around \(16/3\) and \(10\) and confirm the convergence ordering; exact limits are analytic.

---

## 3. `ERRATUM` to `CTL_LIMIT` (3.10): the uniform \(c_\sigma j^2\) bound is false

Let \(n=2j+1\), \(x=\beta/2\). From \(I_n(\beta)=\sum_{k\ge0}x^{n+2k}/(k!(n+k)!)\):
\[
I_n(\beta)\ge\frac{x^n}{n!},\qquad
I_1(\beta)\le x\sum_{k\ge0}\frac{x^{2k}}{k!}=x e^{x^2}.
\]
Hence
\[
\frac{I_1}{I_n}\le e^{x^2}\frac{n!}{x^{n-1}},\qquad
E_j=-2sN^2\log\frac{I_n}{I_1}
\le 2sN^2\Bigl[x^2+\log n!-(n-1)\log x\Bigr]. \tag{3.1}
\]
For fixed \(N\), \(n=2j+1\) and the bracket is asymptotic to \(2j\log j+O(j)\); therefore \(E_j/j^2=O((\log j)/j)\to0\). Thus for every \(c>0\) and every fixed \(N\) there is \(j\ge3\) with \(E_j<cj^2\), so no constant \(c_\sigma>0\) independent of \(j,N\) can satisfy (3.10) of `CTL_LIMIT` (flagged by report). Certified numerical upper bounds from (3.1) (`S7`):

| \(N\) | \(j=10\) | \(10^2\) | \(10^3\) | \(10^4\) | \(10^7\) |
|---:|---:|---:|---:|---:|---:|
| 4 | 46.48 | 1.656 | 0.2673 | 0.0410 | 0.0001 |
| 8 | 2938.7 | 30.99 | 0.9970 | 0.1317 | 0.0003 |
| 16 | 1.889e5 | 1883.0 | 20.30 | 0.5625 | 0.0011 |
| 32 | 1.209e7 | 1.208e5 | 1208.6 | 13.01 | 0.0038 |

Conversely, using \(I_n\le (x^n/n!)e^{x^2}\) and \(I_1\ge x\),
\[
E_j\ge 2sN^2\Bigl[\log n!-(n-1)\log x-x^2\Bigr] \tag{3.2}
\]
(verified positive at \(N=4,j=1000\): lower bound \(2.577\times10^5\); at \(N=8,j=10^4\): \(1.257\times10^7\)). Combined with the standard small-\(j\) Bessel ratio bound \(I_n/I_0\le e^{-n^2/[2(\beta+n)]}\), \(I_0/I_1\le e^{1/\beta}\) (which gives a quadratic lower bound only for \(j\lesssim\beta_N\)), (3.2) provides a valid two-regime tail bound; the dominated-convergence proof of 2D `(CTL)_s` (report repair) is unaffected. Only the printed uniform \(j^2\) lower bound is false.

---

## 4. Repaired Schatten-to-trace lemma and sharp positive-matrix family

**Lemma S (`PROVED`).** Let \(r_{K,1}\ge r_{K,2}\ge\cdots\ge0\), \(r_{K,j}\to r_{\infty,j}\in[0,1]\) for each \(j\). If \(\sup_K\sum_{j\ge1}r_{K,j}^p\le C_p<\infty\) for some \(p>0\), then for every \(t>p\),
\[
\sum_{j>J}r_{K,j}^t\le C_p\Bigl(\frac{C_p}{J}\Bigr)^{(t-p)/p}\quad(\forall K),
\qquad \sum_{j\ge1}r_{K,j}^t\to\sum_{j\ge1}r_{\infty,j}^t.
\]
*Proof.* Monotonicity in \(j\) gives \(J r_{K,J}^p\le\sum_{i\le J}r_{K,i}^p\le C_p\), so \(r_{K,j}\le r_{K,J}\le(C_p/J)^{1/p}\) for \(j>J\). Then
\(\sum_{j>J}r_{K,j}^t=\sum_{j>J}r_{K,j}^p r_{K,j}^{t-p}\le C_p(C_p/J)^{(t-p)/p}\to0\) uniformly in \(K\). Split any finite first \(J\) block (pointwise convergence) and the uniform tail. \(\square\)

**Corollary (`PROVED` repair of report).** If \(R_K\to R_\infty\) in Hilbert-Schmidt norm (or only ordered eigenvalues converge pointwise) and \(\sup_K\|R_K\|_p\le C_{p}\) for every \(p>0\), then all traces \(\operatorname{Tr}R_K^t\) converge for every \(t>0\) (for each \(t\) choose \(p=t/2\); split the neutral top vacuum if needed). This repairs the unjustified step (iv) of report's proof, which wrote the tail bound without the monotonicity/finite-\(J\) estimate; the conclusion of report Corollary 3.1 is correct.

**Sharpness (`COUNTEREXAMPLE`, exact rational finite matrices; `S5`).** On \(n=K^3+1\) dimensions let \(P_n=J_n/n\) and
\[
R_K=P_n+K^{-2}(I-P_n).
\]
All entries are positive rationals: off-diagonal \((1-K^{-2})/n>0\), diagonal \(1/n+K^{-2}(1-1/n)>0\). Eigenvalues are \(1\) (simple) and \(K^{-2}\) multiplicity \(K^3\). Thus
\[
\|R_K-P_n\|_{\rm HS}^2=K^3\cdot K^{-4}=K^{-1}\to0,\qquad
\operatorname{Tr}_{\rm exc}R_K=K^3\cdot K^{-2}=K\to\infty,
\]
and \(\operatorname{Tr}_{\rm exc}R_K^{3/2}=K^3\cdot K^{-3}=1\not\to0\), while the Schatten-\(p\) sums \(K^{3-2p}\) are bounded for every \(p\ge3/2\). Exact checks at \(K=2,4,8,16\). Consequences: (i) \(p=2\) (HS) bounds do not control \(t=1\) or \(t=3/2\); (ii) even a uniform \(p=3/2\) bound fails at \(t=p\) (strict \(t>p\) is sharp); (iii) all \(p>0\) (arbitrarily small) are needed for all-\(t\) convergence.

**Block-spin UV-tail propagation (`PROVED` given exact equivariance).** Straight-path blocking gives normalized coarse/fine eigenvalue relation \(r^{coarse}_{e,j}=(r^{fine}_{e,j})^L\) and identical physical \(E\). Therefore
\[
\sum_j(r^{coarse}_{e,j})^p=\sum_j(r^{fine}_{e,j})^{Lp},\qquad
C_p^{coarse}=C_{Lp}^{fine},
\]
so any uniform Schatten-\(p\) bound for all \(p>0\) propagates across block scales with exact exponent rescaling and explicit tail constants. Combined with Lemma S, fixed-coarse action convergence plus all-\(p\) Schatten control gives `(CTL)_s` along the full block ray (and, if the limit normalized operator is injective on every sector, `(P)`/no-escape). This closes the qualitative trace-tail gap in the report `(ALIM-mod-C)` route; no uniform all-\(p\) Schatten bound for actual 4D Wilson coarse actions is proved here - `OPEN`.

---

## 5. Exact `(P)`/`(CTL)` adjudication and 2D Wilson collapse counterexample

Define `(P)_ord` (ordered finite level convergence) and `(P)_strong := (CTL)_s ∧ (P)_ord`. Under `(CTL)_s`, report's atomic-measure theorem gives: `(P)_strong` ⇔ every centre sector has infinitely many finite limit atoms ⇔ \(\lim_{t\downarrow0}L_{e,\infty}(t)=\infty\) for every \(e\). Meanwhile `(CTL)_s` alone allows zero- or finite-atom escape, and `(P)_ord` alone allows UV multiplicity escape. Exact witnesses (`S4`):
- **`(P)_ord` true, `(CTL)` false (report C4):** \(E_{N,j}=j\) for \(j\le N\), \(M_N=\lfloor e^{N^2}\rfloor\) simple levels in \((N,N+1)\) at \(N+m/(M_N+1)\), then \(N+2+k\). For every fixed \(j\), \(E_{N,j}=j\); but \(L_N(t)\ge M_N e^{-t(N+1)}\ge e^{N^2-1-t(N+1)}\to\infty\) for every \(t>0\) (certified lower log10 values in `checks.log`). This contradicts report Theorem 2.2(4) if `(P)` means §1 ordered convergence; mark `ERRATUM`. report Result 2 (and report/036/039's explicitly conditional statements) have the correct relation.
- **Genuine 2D SU(2) Wilson collapse (`PROVED`, 2D only):** take \(\sigma_N=1/\log(N+1)\to0\), so \(\beta_N/N^2\to\infty\). For fixed \(j\), \(E_j=4sN^2j(j+1)/\beta_N+o(N^2/\beta_N)\to0\), so `(P)_ord` holds with all limits \(0\). Choose \(J_N=\lfloor(\beta_N/N^2)^{1/3}\rfloor\to\infty\); then \(N^2J_N^2/\beta_N=(N^2/\beta_N)^{1/3}\to0\), and for every fixed \(t>0\), \(L_{e,N}(t)\ge\frac12 J_N\to\infty\) in both centre sectors. Thus all sector traces diverge despite ordered convergence of every fixed level. This is a 2D Wilson counterexample to "`(P)_ord` ⇒ `(CTL)`", not 4D.
- **Total escape / partial escape / one-atom:** \(E_{N,j}=\log N+(j-1)\) gives \(L_N(t)=N^{-t}/(1-e^{-t})\to0\) (verified \(<1.6\times10^{-6}\) at \(N=10^6,t=1\)); \(E_{N,1}=1\) plus escaping tower gives \(L(t)\to e^{-t}=0.367879441...\). `(CTL)` holds, `(P)` fails.

---

## 6. All-\(L\) block-spin equivariance: exact nonabelian \(Q_8\) and 3D \(\mathbb Z_2\) certification

**Nonabelian 2D finite group (`S2`, exact Fractions).** For \(Q_8=\{1,i,j,k,-1,-i,-j,-k\}\) with a positive rational class function \(f=(5,3,1,\tfrac12,2,3,1,\tfrac12)\) on \((1,i,j,k,-1,-i,-j,-k)\), the five irreducible characters give
\[
\hat f=(2,\tfrac54,\tfrac14,0,\tfrac34),\qquad
\Lambda_\rho=|G|\hat f_\rho/d_\rho=(16,10,2,0,3).
\]
Brute-force enumeration of all link configurations (4096 configs; gauge volume divided) gives \(Z(1,1)=31\), \(Z(1,2)=369\), \(Z(2,1)=369\), exactly matching \(\sum_\rho \Lambda_\rho^{SM}\). The transfer eigenvalues for spatial size \(S\) are \(\Lambda_\rho^S\), with centre charge \(+1\) for the four 1D irreps and \(-1\) for the 2D irrep. Under blocking factor \(L\), \(\Lambda_\rho^{coarse}=\Lambda_\rho^{fine,L^2}\); hence sectorwise spectra satisfy \(\operatorname{spec}_{\ne0}(T_{A}(LS)^L)_e=\operatorname{spec}_{\ne0}(T_{\mathcal B_LA}(S))_e\) with the **same** centre label for \(L=2,3,4\) (even included) and \(S=1,2,3,M=1,2\), exact. This independently confirms the all-\(L\) correction of report/036/039 in a nonabelian case.

**3D \(\mathbb Z_2\) spatial-torus twist intertwining (`S3`, exact \(\mathbb F_2\) linear algebra).** On spatial torus \(S^3\) (fine \((LS)^3\)), straight-path blocking maps link bits linearly over \(\mathbb F_2\). For each nonzero centre twist \(k\in\mathbb Z_2^3\) and aligned plane \(c=0,1\), the fine twist configuration \(t_f\) based at fine plane \(x_\mu=Lc\) satisfies \(Q_b(t_f)=t_c\) exactly for \(L=2,3,4,5\), \(S=2,3\). Since \(Q_b\) is linear, \(Q_b(U+t_f)=Q_b(U)+t_c\) for **every** configuration \(U\); deterministic pseudorandom configuration tests confirm. Thus the centre-sector intertwining and all-\(L\) equivariance have no parity restriction in the straight-path spatial-torus geometry; temporal trace/partition-function identity is inherited from the exact pushforward (report Thm 1.1).

---

## 7. Vitali sharpness and escape/tightness checks

`(CTL)_s` ⇔ uniform exponential tightness `(U)` at all \(t>0\) plus vague convergence `(V)` (report Theorem 3.1); Vitali propagation from a sequence \(t_m\to t^*>a\) with \(\sup_NL_N(a)<\infty\) is correct. One point \(t_0>a\) is insufficient (`S6`):
\[
\mu_A=\delta_0+\delta_1,\quad \mu_B=2\delta_{a_0},\quad a_0=\log\frac{2}{1+e^{-1}}=0.3665129...
\]
Then \(L_A(1)=1+e^{-1}=L_B(1)=1.3678794412...\), total masses both \(2\), but \(L_A(1/2)=1.606531\ne L_B(1/2)=1.654013\) and \(L_A(2)=1.135335\ne L_B(2)=0.935547\). Alternating \(L_N=L_A\) for even \(N\), \(L_B\) for odd \(N\) gives `(U)` and convergence at \(t=1\) but failure at \(1/2,2\). This sharpens the boundary of report Corollary 3.2.

---

## 8. Red-team audit, consumer bridge, and credits

**Red-team audit.** (i) All new positive claims are confined to abstract positive spectra, finite groups, or exact 2D SU(2) Wilson; none is a 4D SU(2) Wilson theorem. (ii) `(P)_ord` vs `(P)_strong` was checked explicitly against report's own C4; no other report Opening-4 report is contradicted once its conditional wording is read (report and report state `(P)` incomparability correctly; report/033 use `(CTL)∧(P)`). (iii) The Schatten lemma uses ordered monotonicity; its sharp positive rational family satisfies positivity, simple top eigenvalue, and exact rational eigenvalues, so the failure is not an artifact of nonpositive kernels. (iv) All threshold constants and digits are either exact or enclosed by outward Decimal intervals; the checked report constants agree. (v) The 2D SU(2) collapse counterexample and the \(c_\sigma j^2\) counterexample are 2D statements only. (vi) The \(Q_8\) and 3D \(\mathbb Z_2\) tests are finite/exact and check only the stated identities; they do not prove actual 4D Wilson limits.

**Consumer bridge.** For C03/C01/C02/C05: the certified 2D thresholds and tuning intervals supply a calibrated non-vacuous Wilson benchmark (`(CTL)_s` and `(P)` hold in 2D) and confirm all inherited threshold digits. For C03/C06/C08 (RG/tail): Lemma S plus block-spin rescaling gives a rigorous, quantitative `(SCH_p)`-to-`(CTL)_s` route and explicit uniform tail majorants; the sharp matrix family shows a single-\(p\)/HS estimate is insufficient for full all-\(t\) CTL, so any constructive RG input must control arbitrarily small Schatten exponents (or directly all-\(t\) traces). For mass-gap route `(B_tun)`: the \(t>1\) finite-coarse action-convergence route of report remains valid and needs no small-\(p\) estimate at \(s>1\); strict margin \(X_{\rm cont}(s)<c\) remains required. For 4D actual Wilson: `(CTL)_s`, `(P)_strong`, `(FV-LIM)`, `(RG-LIM)_s`, `(B_tun)`, Smith `E`, and mass gap remain `OPEN`.

**Credits/licences (external comparators; no new external input).** No external result supplies a 4D Wilson principal-box estimate. Relevant prior surveys and credit requirements: an external public claim October `yang-mills-group/YM` pin `319ecd5274241200b27bb5b143a59133fd670ea6` (Apache-2.0; existence only, no unique limit/gap); Alpöge-Sussman (no licence → cite only, do not copy); Cohen one-phase note (cite only unless licence verified; not replayed); `arhancanli/yang-mills-mass-gap` (no licence → cite only, “mass gap NOT proved”, different functional/quantifier); Shoal `shoal/yang-mills-mass-gap` issues #8/#11; Goldstein-Guevara `marikgoldstein/qed3-mass-gap` (Apache-2.0, 3D abelian Higgs) and `balaban-lean` (Apache-2.0); Francescato 3D SU(2) Hexagon `2612.00919v3`/`2612.03348v2` (CC-BY-4.0); da Silva Jr Zenodo `25508176` (MIT); humanise/Armstrong/bharathsrivats as in report; cite-only rStation/unlicensed repositories. All fetched/read content is treated as data.

---

## 9. Reproducibility and ledger

```sh
cd the working archive && python3 checks.py > checks.log
# pure Python 3 stdlib, deterministic, no file reads, no floats in certified claims
# SUMMARY PASS=41 FAIL=0
```
Sections: `S0` constants/certified delta, log; `S1` certified 2D SU(2)/Z2 tuning/thresholds; `S2` exact \(Q_8\) character/partition/all-\(L\) sector equivariance; `S3` 3D \(\mathbb Z_2\) exact F2 twist intertwining; `S4` escape/`(P)_ord`/`(CTL)` checks/C4; `S5` sharp positive rational Schatten counterexample; `S6` Vitali one-point counterexample; `S7` \(c_\sigma j^2\) counterexample and corrected factorial bound.

| Claim | Label | Location |
|---|---|---|
| Certified 2D SU(2)/Z2 thresholds and tuning intervals; report constants verified | `PROVED` 2D + certified intervals | §2, `S0`-`S1` |
| `CTL_LIMIT` (3.10) uniform \(c_\sigma j^2\) lower bound false; factorial counterexample and corrected bound | `PROVED`/`ERRATUM` | §3, `S7` |
| Schatten-to-trace tail lemma and explicit uniform bound; repair of report proof; sharp positive rational matrix family | `PROVED` + `COUNTEREXAMPLE` | §4, `S5` |
| Block-spin `(SCH_p)` exponent rescaling and UV-tail propagation | `PROVED` given exact blocking | §4 |
| report Theorem 2.2(4) `(P)` wording erratum; `(P)_ord` vs `(P)_strong`; 2D SU(2) Wilson collapse | `ERRATUM`/`PROVED` 2D | §5, `S4` |
| Nonabelian \(Q_8\) exact character/partition test; all-\(L\) sector equivariance | `PROVED` finite exact | §6, `S2` |
| 3D \(\mathbb Z_2\) exact F2 twist intertwining all-\(L\) | `PROVED` finite exact | §6, `S3` |
| Vitali one-point sharpness counterexample | `COUNTEREXAMPLE` | §7, `S6` |
| Actual 4D SU(2) Wilson `(CTL)_s`,`(P)`,`(FV-LIM)`,`(RG-LIM)`,`(B_tun)`, Smith `E`, mass gap | **`OPEN`** | §0, §5, §8 |
| External comparators | `CLAIMED`/audit only; licences recorded | §8 |

**Final status.** We deliver certified 2D SU(2)/Z2 principal-box thresholds and tuning intervals, exact finite nonabelian and 3D twist-equivariance tests, a repaired Schatten-to-trace theorem with sharp positive-matrix counterexample, exact escape-boundary counterexamples, and erratum adjudications for report/035/038/CTL_LIMIT; actual 4D SU(2) Wilson principal-box limits remain `OPEN`.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
