# report - C05 X3 Adversarial/Red-Team 3: tuned-box multiplicity gap, corrected exact 2D SU(2) Wilson evaluation, and zero-free/plaquette errata

**Slot:** report · Campaign C05 · Role X3 (Adversarial/Red-Team 3)
**Labels (used once):** `PROVED` = exact theorem/algebra in the stated class; `PROVED-CONDITIONAL` = named hypothesis; `NUMERICAL` = certified floating/bisection computation with reported brackets; `COUNTEREXAMPLE` = explicit object in an abstract/model class, never actual 4D Wilson; `OPEN` = unresolved actual 4D SU(2) Wilson target. **All 4D SU(2) Wilson `(B°)`/`(B_tun)`/`(P)`/`E`, mass gap and Clay statements remain `OPEN`; nothing here is a 4D Wilson theorem.**

---

## 0. Verdict at a glance

1. **Exact tuned-box evaluation for actual 2D SU(2) Wilson (`PROVED` + `NUMERICAL`).** Using the corrected normalization \(Z_{2,n_s\times n_t}(\beta)=\sum_{k\ge1}(2I_k(\beta)/\beta)^{n_s n_t}\) (report/110), the transfer eigenvalues are \(\lambda_k=(2I_k(\beta)/\beta)^{n_s}\), normalized \(r_k=(I_k(\beta)/I_1(\beta))^{n_s}\), and with \(A=n_s n_t\), \(q:=\tau m_{\rm phys}=A\log(I_1/I_2)\),
   \[
   B^\circ \iff S_A(\beta):=\sum_{k\ge2}\Big(\frac{I_k(\beta)}{I_1(\beta)}\Big)^{A}\le\delta
   \iff q\ge a_*+\log M_{\rm eff},\qquad
   M_{\rm eff}=1+\sum_{k\ge3}\Big(\frac{I_k(\beta)}{I_2(\beta)}\Big)^{A}.
   \]
   The exact continuum tuned-box limit has \(r_k^{n_t}\to e^{-z(k^2-1)}\), \(z=A/(2\beta)\), and exact threshold
   \[
   z_*=3.003617537307035817174449497062\ldots,\qquad
   q_c=3z_*=9.010852611921107451523348491186\ldots
   =a_*+3.0041895014543255\times10^{-7},
   \]
   with \(M_{\rm eff}=1+3.0041895014543255\times10^{-7}\). Thus in exact 2D SU(2) Wilson the multiplicity gap is **tiny but nonzero**: the naive edge criterion \(q\ge a_*\) misses the true threshold by \(3.0041895\times10^{-7}\) in \(\tau m_{\rm phys}\). Finite-\(A\) values are tabulated in §2 (e.g. \(A=16\): \(q_*=a_*+1.310189\times10^{-6}\); \(A=400\): \(q_*=a_*+3.011135\times10^{-7}\)).
2. **Erratum E1 (`COUNTEREXAMPLE` to a stale 2D table):** report §4.2/checks.py §8 still used the withdrawn normalization \(c_m=2m I_m(\beta)/\beta\). Its level crossing \(\beta_t=2.446918311289\) (\(I_1=2I_2\)), ratios \(c_m/c_1=(1,1,0.54794,\ldots)\), and the claimed 2D tuned-box failure along \(\beta_n=\beta_t+1/n^3\) are artifacts. With the exact \(c_k=2I_k/\beta\), \(c_1>c_2>\cdots>0\) for all \(\beta>0\), and along \(\beta_n=\beta_t+1/n^3\) the corrected edge exponent is \(E_n=n^2\log(I_1/I_2)=44.327,177.429,709.774\) at \(n=8,16,32\) (not \(0.0342,0.0171,0.0086\to0\)): B° holds with huge margin, the opposite of the stale table.
3. **Erratum E2 (`PROVED` arithmetic):** report §5.1/checks.py §3 (and its summary) counted \(P=18T_0^2\) plaquettes on the principal box \((2T_0)^3\times T_0\) by summing transverse products. The count is \(P=6\prod L=48T_0^4\) (direct enumeration at \(T_0=1\) gives 48, not 18). Corrected positivity strip \(\delta_{\rm pos}=\pi/(2P)=\pi/(96T_0^4)\) and ratio \(\delta_*/\delta_{\rm pos}=176T_0^4/\pi^2\) (1444.435 at \(T_0=3\), vs the printed 60.185). The conclusion (rigorous positivity strip far below \(\delta_*=11/(6\pi)=0.583568\)) is strengthened, not weakened.
4. **Sharp zero-free-strip / \((B_{\rm tun})\) boundary (`PROVED` in the exponential-gap 2-state PF class; extension of report/054 quantifiers).** For \(T_{a,c}(\beta)=\frac12[[1+r,1-r],[1-r,1+r]]\), \(r=e^{-a e^{-\beta/c}}\), exact zeros lie on \(\mathrm{Im}\,\beta=\pm\pi c/2+2\pi cq\); width \(W=\pi c/2\) is maximal. Along one-loop tuning \(\beta_N=c_1\log N\) (\(c_1=11/(3\pi^2)=0.371511\ldots\)):
   - \(W>\delta_*\): \(N h=N a e^{-\beta_N/c}=aN^{1-\delta_*/W}\to\infty\), so B° and \((B_{\rm tun})\) hold eventually for every \(a>0\);
   - \(W<\delta_*\): \(N h\to0\), so for every fixed \(t_0\), \(T_0h\le t_0Nh\to0\) and \((B_{\rm tun})\) **fails for every \(t_0\) and every \(a>0\)**;
   - \(W=\delta_*\): under the actual two-loop tuning, \(Nh=a(\log N)^{-51/121}\to0\) (table: \(N=10^3\ldots10^{24}\), \(Nh=0.807\to0.463\) for \(a=1\)), so again \((B_{\rm tun})\) fails for every \(a>0,t_0>0\). Under one-loop exact tuning only the \(t_0=1\) B° criterion holds iff \(a\ge a_*\).
   Hence, in this analytic PF class, a zero-free strip gives a useful sufficient condition only when \(W>\delta_*\) (strict) AND with quantitative decay/growth control; the critical strip \(\delta_*\) is on the failure side once the two-loop term is included. The rigorously known 4D lattice positivity strip \(\delta_{\rm pos}=\pi/(96T_0^4)\) is vastly below \(\delta_*\).
5. **Multiplicity-gap / truncation stress tests (§4).** `PROVED-CONDITIONAL`: the exact criterion is \(q\ge a_*+\log M_{\rm eff}\); \(M_{\rm eff}\) is not uniformly bounded in 4D: free Maxwell has \(X(T)=1.411352,1.208897,1.067648>c\) at \(T=3,4,6\) (exact lattice sums) and rigorous lower bound \(12[-\log(1-e^{-\pi})]=0.530105=4342.6c\), with huge mode multiplicity; report's v4 MAC box has \(M_{\rm eff}=240.24\) while in exact 2D SU(2) tuned boxes \(M_{\rm eff}-1\approx3\times10^{-7}\). A finite character truncation is a lower bound for the positive 2D spectrum: at \(A=16\), \(K=2\) misses \(1.599\times10^{-10}\) of \(S_A\) (relative \(1.31\times10^{-6}\) in \(q\)), while \(K=8\) tail is \(4.05\times10^{-72}\); without an upper tail majorant (C06) a truncated pass never certifies B°. The crude rank shift \(\log(d-1)\) grows like the state-space dimension and cannot replace \(\log M_{\rm eff}\).

---

## 1. Exact 2D SU(2) Wilson transfer spectrum and tuned-box theorem

### 1.1 Exact spectrum (`PROVED`)

For a 2D \(n_s\times n_t\) periodic lattice with Wilson action \(E=\sum_p\cos\theta_p\) and Haar measure, character expansion and the SU(2) identity \(\int\chi_j([U,V])dUdV=1/d_j\) give (report §1.2; numerator \(2I_k(\beta)/\beta\) with \(k=d_j=2j+1\)):
\[
Z_{2,n_s\times n_t}(\beta)=\sum_{k=1}^{\infty}c_k(\beta)^{n_s n_t},\qquad c_k(\beta)=\frac{2I_k(\beta)}{\beta}.
\]
For a spatial circle of \(n_s\) links, the transfer matrix has eigenvalues \(\lambda_k(\beta)=c_k(\beta)^{n_s}\) (one per \(k=1,2,\ldots\), since the gauge-invariant Hilbert space on a 1D periodic slice is spanned by \(\chi_j(U_{\rm hol})\)). For real \(\beta>0\), \(I_1(\beta)>I_2(\beta)>\cdots>0\), so \(r_k:=\lambda_k/\lambda_1=(I_k/I_1)^{n_s}\in(0,1)\) and \(\lambda_1\) is the Perron eigenvalue. With \(T=n_t\), \(A=n_sn_t\), the exact trace defect and B° condition are
\[
X=\log\frac{Z_{2,n_s\times n_t}}{\lambda_1^{n_t}}=\log\Big(1+\sum_{k\ge2}\Big(\frac{I_k(\beta)}{I_1(\beta)}\Big)^{A}\Big),
\]
\[
B^\circ\iff S_A(\beta)\le\delta,\qquad \delta=e^{1/8192}-1,\quad a_*=\log(1/\delta).
\]
The first excited level \(k=2\) (spin \(j=1/2\)) has \(\tau m_{\rm phys}:= -T\log r_2=A\log(I_1/I_2)\) and
\[
M_{\rm eff}:=\frac{S_A}{(I_2/I_1)^A}=1+\sum_{k\ge3}\Big(\frac{I_k(\beta)}{I_2(\beta)}\Big)^A,
\]
so identically \(-\log S_A = q-\log M_{\rm eff}\), and \(B^\circ\iff q\ge a_*+\log M_{\rm eff}\) (exact deficit identity specialized to 2D Wilson; cf. report Lemma). \(Z_{2,1}(\beta)=(e^\beta-I_0(\beta))/\beta\) and \(Z_{2,1}'(0^+)=1/4\) confirm the normalization (`checks.py` S1, estimate 0.250002).

### 1.2 Threshold theorem (`PROVED` + `NUMERICAL` certification)

**Theorem 1 (2D tuned-box B° threshold).** For every \(A=n_s n_t\ge1\), \(S_A(\beta)=\sum_{k\ge2}(I_k(\beta)/I_1(\beta))^A\) is continuous and strictly increasing on \((0,\infty)\) from \(0\) to \(+\infty\) (standard SU(2) Bessel ratio monotonicity \(I_{k+1}/I_k\uparrow1\); checked on a \(\beta\)-grid in `checks.py` S1). Hence there is a unique \(\beta_*(A)\in(0,\infty)\) with \(S_A(\beta_*(A))=\delta\), and \(B^\circ\iff \beta\le\beta_*(A)\iff z=A/(2\beta)\ge z_A:=A/(2\beta_*(A))\). At the threshold,
\[
q_*:=A\log\frac{I_1(\beta_*)}{I_2(\beta_*)}=a_*+\log M_{\rm eff}(\beta_*)
\]
exactly.

**Theorem 2 (continuum tuned-box limit).** Fix \(z>0\) and let \(A\to\infty\), \(n_s,n_t\to\infty\) with \(\beta=A/(2z)\). From \(I_k(\beta)\sim e^\beta/\sqrt{2\pi\beta}\,(1-(4k^2-1)/(8\beta)+O(\beta^{-2}))\),
\[
r_k^{n_t}=\Big(\frac{I_k(\beta)}{I_1(\beta)}\Big)^{A}\longrightarrow e^{-z(k^2-1)},
\]
and (dominated convergence on the sum for every fixed \(z>0\)) \(X\to\log\Theta(z)\), \(\Theta(z):=\sum_{k\ge1}e^{-z(k^2-1)}\). Thus the continuum B° threshold is \(z_*\) solving \(\Theta(z_*)=1+\delta\), with exact active multiplicity
\[
M_{\rm eff}^{\rm cont}=1+\sum_{k\ge3}e^{-z_*(k^2-4)},\qquad q_c=3z_*=a_*+\log M_{\rm eff}^{\rm cont}.
\]
Numerically (`checks.py` S2, 70-digit Decimal bisection) \(z_*=3.003617537307035817174449497062\ldots\), \(q_c=3z_*=9.010852611921107451523348491186\ldots\), \(q_c-a_*=3.0041895014543255\times10^{-7}\), \(M_{\rm eff}^{\rm cont}=1+3.0041895014543\times10^{-7}\). The leading correction is \(e^{-5z_*}=3.004190\times10^{-7}\) (matching \(q_c-a_*\)) with \(k=4\) contribution \(e^{-12z_*}\approx2.1\times10^{-16}\).

### 1.3 Certified finite-\(A\) tuned-box table (`NUMERICAL`; brackets in checks.log)

All \(\beta_*(A)\) bracketed by bisection to width \(\le1.5\times10^{-14}\); identity residual \(|q_*-a_*-\log M_{\rm eff}|\le6\times10^{-14}\). Exact identity `PROVED`.

| \(A=n_s n_t\) | \(\beta_*(A)\) | \(q_*=\tau m_{\rm phys}\) threshold | \(\log M_{\rm eff}\) | \(z_A=A/(2\beta_*)\) |
|---:|---:|---:|---:|---:|
| 4 | 0.423583655127 | 9.010876784257 | 2.447276e-05 | 4.721618 |
| 16 | 3.013482350754 | 9.010853621691 | 1.310189e-06 | 2.654736 |
| 36 | 6.459330709974 | 9.010852733378 | 4.218755e-07 | 2.786666 |
| 64 | 11.138816096197 | 9.010852643659 | 3.321570e-07 | 2.872837 |
| 100 | 17.137833273752 | 9.010852623989 | 3.124870e-07 | 2.917522 |
| 144 | 24.465296608425 | 9.010852617536 | 3.060337e-07 | 2.942944 |
| 256 | 43.112167174464 | 9.010852613641 | 3.021386e-07 | 2.968999 |
| 400 | 67.084424288820 | 9.010852612616 | 3.011135e-07 | 2.981318 |
| \(\infty\) (continuum) | - | 9.010852611921 | 3.0041895e-07 | \(z_*=3.003617537\) |

The edge criterion \(q=a_*\) would place the threshold at \(z_{\rm edge}=a_*/3=3.0036174371673858\), differing from \(z_*\) by \(1.001\times10^{-7}\); the exact finite-\(A\) correction is the log effective multiplicity and is positive, as required.

### 1.4 Corrected zeros of \(Z_{2,A}\) (`NUMERICAL`; repair of earlier working reports 2D narrative)

Zeros of \(Z_{2,A}=\sum c_k^A\) coincide (away from \(c_1=0\)) with zeros of \(G_A=\sum_k(I_k/I_1)^A\). Newton solutions with residuals \(3\times10^{-13}\)-\(9\times10^{-16}\); a grid scan on \(|\mathrm{Im}\,\beta|\le2.4\), \(|\mathrm{Re}\,\beta|\le2.5\) gives \(\min|G_A|>0.53\) for every tested \(A\) (`checks.py` S2):

| \(A=n^2\) (square torus) | nearest corrected zero |
|---:|---|
| 1 | \(-0.71062+3.40537i\) |
| 4 (\(n=2\)) | \(0.93656+2.89416i\) |
| 9 (\(n=3\)) | \(-0.20367+2.64072i\) |
| 16 (\(n=4\)) | \(1.28129+3.15549i\) |
| 25 (\(n=5\)) | \(1.22222+3.09319i\) |
| 36 (\(n=6\)) | \(0.98895+2.90774i\) |

The nearest imaginary parts wander in \(2.64\)-\(3.41\) with no evidence of \(n^{-2}\) pinching; the positivity strip \(\pi/(2n^2)\) is far smaller (e.g. \(\pi/32=0.098\) at \(n=4\)). **report's adjudication (wrong formula, no exact 2D zero wall) is confirmed; the stale 2D table of report §4.2 must be withdrawn.**

---

## 2. Red-team errata and hostile checks

### 2.1 E1 - report 2D tuned-box table (`COUNTEREXAMPLE` to stale table)

report §4.2 and checks.py §8 use \(c_m=2mI_m/\beta\), giving \(\beta_t=2.446918311289\) from \(I_1=2I_2\), \(c_m/c_1=(1,1,0.54794,0.20857,\ldots)\) and edge exponent \(E_n=-n^2\log(c_2/c_1)\to0\) at \(\beta_n=\beta_t+1/n^3\). The exact 2D Wilson normalization (report/110) is \(c_k=2I_k/\beta\), so \(c_2/c_1=I_2/I_1=1/2<1\) at \(\beta_t\) and \(c_1>c_2\) for every \(\beta>0\) (`checks.py` S1: strict \(I_k>I_{k+1}\) on samples). At the same fake tuning:

| \(n\) | \(\beta_n=\beta_t+1/n^3\) | stale wrong \(E_n=-n^2\log(2I_2/I_1)\) | corrected \(E_n=n^2\log(I_1/I_2)\) |
|---:|---:|---:|---:|
| 8 | 2.448871436 | \(-0.034224\) | 44.3272 |
| 16 | 2.447162452 | \(-0.017122\) | 177.4286 |
| 32 | 2.446948829 | \(-0.008561\) | 709.7742 |

Corrected conclusion: the fake crossing/level-dominance mechanism does not exist in 2D SU(2); exact 2D Wilson B° holds with enormous margin along that tuning. The true 2D threshold is Theorem 1-2 (\(q_c=9.0108526119\ldots\), \(\beta_*(A)\)).

### 2.2 E2 - report plaquette count and positivity strip (`PROVED` arithmetic erratum)

On the principal box \((2T_0)^3\times T_0\) the lattice has lengths \(L=(2T_0,2T_0,2T_0,T_0)\), volume \(8T_0^4\), and \(P=6\prod L=48T_0^4\) plaquettes (six orientations, one per base site). report's `plaquette_count` sums products of the two *transverse* lengths, giving \(18T_0^2\) (18 at \(T_0=1\)); direct oriented-link enumeration on the \(T_0=1\) torus gives 48 (`checks.py` S3). Corrected:
\[
P=48T_0^4,\qquad \delta_{\rm pos}=\frac{\pi}{2P}=\frac{\pi}{96T_0^4},\qquad
\frac{\delta_*}{\delta_{\rm pos}}=\frac{176}{\pi^2}T_0^4
\]
versus the printed \(P=18T_0^2\), \(\delta_{\rm pos}=\pi/(36T_0^2)\), ratio \((66/\pi^2)T_0^2\). At \(T_0=3\): \(1444.435\) vs \(60.185\). The corrected ratio grows as \(T_0^4\sim N^4s^4\) along a pinned box, so the rigorous positivity strip is even less adequate for any zero-free-strip proof at \(\delta_*\). Table of \(P\) for \(T_0=1..7\): \(48,768,3888,12288,30000,62208,115248\).

### 2.3 E3 - zero-free strip phase boundary (`PROVED` in analytic 2-state PF family; quantifier extension)

For \(T_{a,c}(\beta)=\frac12[[1+r,1-r],[1-r,1+r]]\), \(r=e^{-h}\), \(h=a e^{-\beta/c}\) (`report/054` family), \(Z_N=1+e^{-Nh}\). Exact zeros: \(Nh(\beta)=i\pi(2m+1)\), i.e. \(\beta=c\log(aN/((2m+1)\pi))-i\pi c/2+2\pi icq\); maximal uniform zero-free strip \(|{\rm Im}\,\beta|<\pi c/2=:W\). Along \(\beta_N=c_1\log N\), \(Nh(\beta_N)=a N^{1-\pi c_1/(2W)}=aN^{1-\delta_*/W}\):
- \(W>\delta_*\): \(Nh\to\infty\); B° holds at \(T_0=N\) for every \(a>0\), and \((B_{\rm tun})\) holds for every \(a>0\) (choose any \(T_0\le Nt_0\); exponent \(T_0h\to\infty\)).
- \(W<\delta_*\): \(Nh\to0\); for every \(t_0>0\), \(X(T_0)\to\log2>c\) for all admissible \(T_0\le Nt_0\), so \((B_{\rm tun})\) fails for every \(t_0,a>0\).
- \(W=\delta_*\) (\(c=c_1\)): one-loop gives \(Nh=a\), so \(T_0=N\) B° iff \(a\ge a_*\); under the actual two-loop tuning \(\ell(\beta)=\beta/c_1-(51/121)\log(1+\beta/4)\), \(Nh=a(\log N)^{-51/121}\to0\) (`checks.py` S4: \(Nh=0.8074,0.7019,0.5817,0.4633\) at \(N=10^3,10^6,10^{12},10^{24}\) for \(a=1\)), and for every \(t_0\), \(T_0h\le t_0Nh\to0\); hence \((B_{\rm tun})\) fails for every \(a>0,t_0>0\).
This makes sharp the qualitative warning of report/054: strip width must be **strictly above** \(\delta_*=11/(6\pi)\) in this class, while the actual 4D positivity strip is \(\pi/(96T_0^4)\ll\delta_*\). It is an abstract counterexample, not an actual Wilson theorem.

---

## 3. Multiplicity gap: exact bounds and failure modes

### 3.1 Exact tuned-box criterion and gap (`PROVED`)

For any positive-transfer spectrum \(1=r_0\ge r_1\ge\cdots\ge0\) with \(T\) time steps, \(q=-T\log r_1=\tau m_{\rm phys}\), \(S=\sum_{j\ge1}r_j^T\), \(M_{\rm eff}=S/r_1^T=\sum_{j\ge1}(r_j/r_1)^T\ge1\):
\[
B^\circ\iff S\le\delta\iff q\ge a_*+\log M_{\rm eff}.
\]
Hence the single-gap deficit is exactly the nonnegative entropy \(\log M_{\rm eff}\). For two-state spectra \(M_{\rm eff}=1\), and \(q\ge a_*\) is exact; for \(d\)-state positive spectra \(M_{\rm eff}\le d-1\), with sharp bound \(q\ge a_*+\log(d-1)\) (report/051/054). If only a fixed active-band multiplicity bound \(M_{\rm eff}\le M\) is available, the sharp sufficient/necessary form is \(q\ge a_*+\log M\); the crude rank shift \(\log d\) is unusable when \(d\) grows with the box (in 4D, \(d\) grows at least like the number of momentum modes \(\sim T_0^3\) or worse).

### 3.2 Dimension/volume dependence of the gap (`PROVED` formulas / `NUMERICAL` comparators)

- **Exact 2D SU(2) tuned box:** \(M_{\rm eff}-1\to3.0041895\times10^{-7}\) (continuum), \(3.0\times10^{-5}\) at \(A=4\); the gap is tiny because \(I_3/I_2\ll1\) and the area power \(A\) suppresses \(k\ge3\).
- **4D free Maxwell comparator:** exact lattice sums at \(T=3,4,6\) give \(X=1.411352,1.208897,1.067648\), all \(\gg c=1.2207\times10^{-4}\); rigorous lowest-shell lower bound \(12[-\log(1-e^{-\pi})]=0.5301053109=4342.62c\). The lowest edge exponent is \(T\omega_{\min}=\pi=3.14159<a_*\) and the multiplicity of momentum modes diverges with the box, so the edge criterion passes/fails independently of \(M_{\rm eff}\)'s growth.
- **Massive free v4 MAC box:** report's quoted \(M_{\rm eff}=240.24\), \(q=13.9075>a_*\) yet \(X/c=1.795\) (B° fails); the exact requirement is \(q\ge a_*+\log M_{\rm eff}=14.4925\). Thus in 4D the gap can be \(O(1)\)-\(O(\log V)\); no volume-uniform \(O(1)\) bound exists in these comparators. Actual 4D Wilson \(M_{\rm eff}\) along tuning is `OPEN`.

### 3.3 Truncation stress test (`PROVED` inequality + `NUMERICAL` 2D benchmark; feeds C06)

If \(S^{(K)}=\sum_{k=2}^K (I_k/I_1)^A\) is a finite-character truncation of the positive 2D spectrum, then \(S^{(K)}\le S_A\); a truncated B° pass \(S^{(K)}\le\delta\) never implies B° without an upper tail majorant. At \(A=16\), \(K=2\) misses \(S-S^{(2)}=1.599\times10^{-10}\) (which equals the whole multiplicity correction to \(q\): \(\log(1+S)\approx1.31\times10^{-6}\) relative to \(q\)), while \(K=8\) leaves tail \(4.05\times10^{-72}\). Adaptive schedules must carry both (i) a rigorous tail majorant for the trace and (ii) signed control when non-positive/complex character coefficients are truncated; in 2D exact positivity makes the sign one-sided, which cannot be assumed for general 4D truncations without the C06 lemma.

### 3.4 Stress summary for C05 proof attempts

| Failure mode | Exact witness / bound | Status |
|---|---|---|
| zero-free strip alone implies B° | \(T_{a,c}\) family: same strip width \(W\) for all \(a>0\), B° threshold \(a\ge a_*\) | `COUNTEREXAMPLE` (report/054; §2.3) |
| critical strip \(\delta_*\) suffices | two-loop \(Nh\to0\); \((B_{\rm tun})\) fails for all \(a,t_0\) | `PROVED` / `COUNTEREXAMPLE` (§2.3) |
| single-gap edge criterion suffices | \(M_{\rm eff}>1\) exact deficit; d=3 equal-multiplet; 4D free/MAC boxes | `COUNTEREXAMPLE` abstract / `NUMERICAL` comparator |
| crude state-count shift \(\log(d-1)\) usable in 4D | \(d\) grows with volume; exact object is \(M_{\rm eff}\) | `PROVED` (formal) / `OPEN` actual Wilson |
| truncated trace certifies untruncated B° | positive exhaustion \(S^{(K)}\uparrow S\); at \(A=16\) \(K=2\) tail \(1.6\times10^{-10}\) vs \(K=8\) \(4\times10^{-72}\) | `PROVED` / `NUMERICAL` 2D |
| positivity strip at principal box adequate | corrected \(\delta_{\rm pos}=\pi/(96T_0^4)\); \(\delta_*/\delta_{\rm pos}=176T_0^4/\pi^2\) | `PROVED` arithmetic erratum E2 |

---

## 4. Consumer bridge and comparison with competing openings

- **C05 (this campaign):** actual 4D tuned-box \(B^\circ/(B_{\rm tun})\) remains `OPEN`; our theorem is exact only for 2D SU(2) Wilson (actual Wilson in adjacent dimension) plus abstract PF obstructions. The 2D exact threshold \(q_c=a_*+3.0041895\times10^{-7}\) shows the required form \(q\ge a_*+\log M_{\rm eff}\); any 4D proof claiming \(q\ge a_*+\varepsilon\) must supply a volume-uniform \(M_{\rm eff}\le e^\varepsilon\) or replace the edge by the full trace \(S\le\delta\).
- **C06 adaptive truncation:** exact 2D benchmark supplies a clean certified schedule (positivity \(c_k>0\), \(S^{(K)}\uparrow S\), \(K=2\) vs \(K=8\) tail at \(A=16\)); the 4D engine must additionally provide an upper tail majorant with explicit sign/multiplicity control for the tuned box. Our tail numbers give a validation target for any C06 checker.
- **C04 flux/twist sectors:** in the 2D transfer spectrum the index \(k\) plays the role of the single invariant representation label; in 4D the transfer trace sums all electric-flux/'t Hooft sectors, so \(M_{\rm eff}\) receives sector multiplicity in addition to momentum/parity. Our exact 2D formula is not a 4D sector budget and must not be substituted for one.
- **C01/C03 principal box:** the exact 2D continuum threshold \(z_*=3.0036175373\ldots\) and \(q_c=9.0108526119\ldots\) is a solvable tuned-box comparator, not a 4D estimate. report's corrected positivity strip and zero-free phase boundary show no zero-free-only proof can reach actual 4D \(B_{\rm tun}\) without a new quantitative input.

---

## 5. Credits and provenance

Internal inputs read/used: report, report, report, report, report, report (independent 2D table audited and corrected), report (exact 2D SU(2) normalization adjudication), report, report/376/417 (synthesis/errata context), report/075/077/078/080/082/333 and report `ZEROS.md` (zero-free strip and 2D history). No external theorem is used; external context (Clay unsolved; lower-dimensional/strong-coupling/claim-only comparators) is as recorded in the report survey and external handoff, with credit to report/392/393/394. No unlicensed material copied.

## 6. Reproducibility

From this slot directory:
```sh
python3 checks.py > checks.log 2>&1
```
Pure Python 3 stdlib (math, cmath, decimal, fractions not needed), deterministic, no file reads. `checks.log`: **TOTAL PASS=72 FAIL=0**. Sections S0 constants; S1 exact 2D spectrum and stale-table contrast; S2 tuned-box thresholds, continuum, truncation errors, corrected zeros; S3 plaquette count/positivity erratum; S4 strip-width phase boundary and two-loop table; S5 4D free Maxwell comparator.

## 7. Status ledger

| Item | Status |
|---|---|
| Exact 2D SU(2) Wilson \(Z_{2,n_s\times n_t}=\sum(2I_k/\beta)^{n_s n_t}\); \(B^\circ\iff S_A\le\delta\); \(q\ge a_*+\log M_{\rm eff}\) | `PROVED` |
| 2D continuum threshold \(z_*\), \(q_c=3z_*=a_*+3.0041895\times10^{-7}\); finite-\(A\) table | `PROVED` limit + `NUMERICAL` brackets |
| Corrected 2D nearest zeros (no pinching in A=1..36 scan) | `NUMERICAL` |
| E1 report stale 2D normalization/table; fake tuning contrast | `COUNTEREXAMPLE` to stale table / `PROVED` identities |
| E2 report plaquette count \(P=48T_0^4\), corrected \(\delta_{\rm pos}=\pi/(96T_0^4)\) | `PROVED` arithmetic erratum |
| E3 zero-free strip width \(W\gtrless\delta_*\) \((B_{\rm tun})\) phase diagram; critical two-loop failure | `PROVED` abstract PF class |
| Truncation tail / positive-exhaustion benchmark at \(A=16\) | `NUMERICAL` + `PROVED` positivity |
| Actual 4D SU(2) Wilson \(B^\circ,(B_{\rm tun})\), \(M_{\rm eff}\), \(\tau m_{\rm phys}\) at tuned box, \(E\), mass gap, Clay | `OPEN` |

**Bottom line.** Exact 2D SU(2) Wilson tuned-box evaluation is settled with \(q_c=a_*+3.0041895\times10^{-7}\); two live errata are exposed (report 2D normalization table; report plaquette count); the zero-free strip boundary at \(\delta_*=11/(6\pi)\) and the exact multiplicity-gap criterion \(q\ge a_*+\log M_{\rm eff}\) sharply bound what any 4D tuned-box proof must supply. Actual 4D SU(2) Wilson \(B^\circ/(B_{\rm tun})\) remains `OPEN`.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
