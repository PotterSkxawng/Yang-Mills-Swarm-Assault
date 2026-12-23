## report - Certified tuned-box ratios, effective multiplicity, and the exact multiplicity-gap factorization

**Focus:** zero-free B-degree tuned box/multiplicity gap; certified computation. **Labels:** `PROVED` (exact finite algebra/2D solvable identities/interval enclosures), `COUNTEREXAMPLE` (abstract positive PF model class), `OPEN` (actual 4D SU(2) Wilson). This is not a 4D SU(2) Wilson proof.

### 1. Exact multiplicity-gap factorization and certified truncation sandwich (`PROVED`)

At any tuned box with excited nonincreasing weights \(b_j=e^{-sE_j}\) (\(j\ge1\)), put \(S=\sum_{j\ge1}b_j\), \(q=-\log b_1\), \(M_{\rm eff}=S/b_1\ge1\), \(d_B=-\log S\), \(c=1/8192\), \(\delta=e^c-1\), \(a_*=\log(1/\delta)=9.0108523115021573\ldots\). Then identically
\[
d_B=q-\log M_{\rm eff},\qquad
B^\circ\iff S\le\delta\iff d_B\ge a_*\iff q\ge a_*+\log M_{\rm eff}.
\]
For any truncation \(K\) and tail majorant \(\eta_K\ge\sum_{j>K}b_j\),
\[
q-\log\Big(\frac{\sum_{j\le K}b_j+\eta_K}{b_1}\Big)\le d_B\le q-\log\Big(\frac{\sum_{j\le K}b_j}{b_1}\Big).
\]
Thus \(\log(1+S_K+\eta_K)\le c\) certifies \(B^\circ\) with explicit margin, and \(\log(1+S_K)>c\) certifies failure. Any additive/character truncation majorant converts directly into a certified \(B^\circ\) interval.

### 2. Sharp multiplicity-gap obstruction (`COUNTEREXAMPLE`, abstract PF class)

For \(d\ge3\), \(T_{d,a}(\beta)=rI+(1-r)J/d\), \(r=\exp(-a e^{-\beta})\), is entire, real symmetric, strictly positive primitive, with eigenvalues \(1\) and \(r\) (multiplicity \(d-1\)), \(Z_N=1+(d-1)r^N\), and zero-free strip \(|\operatorname{Im}\beta|<\arctan(\pi/\log(d-1))>0\). On \(\beta_N=\log N\): \(q=a\), \(M_{\rm eff}=d-1\), \(X=\log(1+(d-1)e^{-a})\). Taking \(q=a_*+\varepsilon\) with \(0<\varepsilon<\log(d-1)\) fails \(B^\circ\) despite zero-free strip/PF/compact separation. Certified margins \(X-c>0\): \((d,\varepsilon)=(3,0.3):5.878819452\times10^{-5}\); \((3,0.6):1.191610503\times10^{-5}\); \((5,0.5):1.740614616\times10^{-4}\); \((5,1.0):5.755315173\times10^{-5}\); \((10,1.5):1.230527204\times10^{-4}\). Exact thresholds are \(a_*+\log(d-1)\): \(9.7039994921\) (\(d=3\)), \(10.3971466726\) (\(d=5\)), \(11.2080768888\) (\(d=10\)). The simple-spectrum geometric family \(b_j=e^{-jq}\) has exact threshold \(q\ge a_*+\log(1+\delta)=a_*+c\), and fails for every \(0<\varepsilon<c\) (certified at \(\varepsilon=6\times10^{-5}\): \(S-\delta=7.578565212\times10^{-9}>0\)). Hence no fixed \(\varepsilon\) or zero-free strip replaces \(\log M_{\rm eff}\).

### 3. Certified tuned-box computation in exact 2D SU(2) Wilson (`PROVED` in 2D)

On an \(L_x\times L_t\) torus the exact 2D SU(2) Wilson partition function is \(Z_{L_x,L_t}(\beta)=\sum_{k\ge1}(2I_k(\beta)/\beta)^{L_xL_t}\); transfer eigenvalues \(r_k=(c_k/c_1)^{L_x}\), \(c_k=2I_k/\beta\). Interval arithmetic over `Decimal` with directed rounding, positive Bessel-series tail bounds, geometric continuum tails, and the standard Turán log-concavity bound for Bessel ratios gives rigorous enclosures (widths below \(10^{-15}\)):

- Continuum pinned observable \(x=3g^2s^2/4\), excited sum \(S(x)=\sum_{m\ge1}e^{-xm(m+2)/3}\): \(x_B=9.0108526119211074(1)\) (width \(7.5\times10^{-16}\)), \(s_B=3.4661895720269172(1)\) (\(g^2=1\)); \(M_{\rm eff}(x_B)=1.0000003004189953\), \(\log M_{\rm eff}=3.004189501\times10^{-7}\), \(x_B-a_*=3.004189501\times10^{-7}\). At the tuned box \(q=\tau m_{\rm phys}=x_B\), \(B^\circ\) holds with \(c-X(x_B)>0\), and the exact identity \(q=a_*+\log M_{\rm eff}\) holds.
- Finite lattice, fixed physical box \(s=3.5\), \(g^2=1\): certified \(X=7.65097802\times10^{-5}\) (\(N=2\), \(L_x=14,L_t=7,\beta=16\)), \(9.51942241\times10^{-5}\) (\(N=4,\beta=64\)), \(1.00484037\times10^{-4}\) (\(N=8,\beta=256\)), converging to continuum \(1.023051106\times10^{-4}\); all have \(M_{\rm eff}=1.00000020\), \(q=9.478054,9.259544,9.205462\); tail cut at \(K=4\) characters is \(<10^{-18}\) relative.
- Exact finite-lattice tuned boxes \((L_x,L_t)=(2L,L)\), \(\beta_c(L)\) solving \(X=c\): \(L=7\): \(\beta_c=16.8046935313(4)\), \(q=\tau m_{\rm phys}=9.010852625(1)\), \(M_{\rm eff}=1.0000003130(12)\), \(x_{\rm eff}=3L^2/\beta_c=8.747556(2)\); \(L=14\): \(\beta_c=65.7526554875(4)\), \(q=9.0108526125(3)\), \(M_{\rm eff}=1.0000003011(5)\), \(x_{\rm eff}=8.942604609(1)\). Both intervals verify \(q-(a_*+\log M_{\rm eff})\ni0\); \(q\) converges to the continuum \(x_B\).

These are exact 2D solvable testbed values and certified benchmarks; they prove no 4D statement.

### 4. Status

Actual 4D SU(2) Wilson tuned-box transfer ratios, \(M_{\rm eff}\), \(\tau m_{\rm phys}\), \(B^\circ\)/\((B_{\rm tun})\), and the Clay mass gap remain **`OPEN`**. The exact missing 4D input is a cutoff-uniform bound on \(M_{\rm eff}\) or \(S\) (or the certified truncated-plus-majorant sandwich above); zero-free strips, Perron-Frobenius, real-axis gaps, and any fixed \(\varepsilon\) margin are provably insufficient. Reproducible pure-stdlib code and interval log accompany the full private report.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
