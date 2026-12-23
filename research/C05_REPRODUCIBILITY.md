# Tuned-box reproducibility package: exact identity, multiplicity gap, and certified checks

**Role:** independent formalization/reproducibility rerun for the tuned-box campaign.
**Files in this package:** `REPORT.md`; `repro_c05.py` (pure Python standard library engine); `repro.log` (transcript); `MANIFEST.json` (hashes, dependencies, commands).

## 0. Bottom line

1. **Exact tuned-box master identity (`PROVED`).** For any tuned box with normalized positive transfer spectrum \(1=r_0\ge r_1\ge\cdots\ge0\), excited weights \(b_j=r_j^N=e^{-sE_j}\) (or trace-class limit), total excited trace \(S=\sum_{j\ge1}b_j\), and
   \[
   d_{\rm edge}:=-N\log r_1=sE_1=\tau m_{\rm phys},\qquad
   M_{\rm eff}:=\frac{S}{b_1}=\sum_{j\ge1}e^{-s(E_j-E_1)},
   \]
   one has exactly
   \[
   d_B:=-\log S=d_{\rm edge}-\log M_{\rm eff},\qquad
   B^\circ\iff d_B\ge a_*:=\log\frac1\delta
   \iff d_{\rm edge}\ge a_*+\log M_{\rm eff},
   \]
   where \(c=1/8192\), \(\delta=e^c-1=1.2207776338377108\ldots\times10^{-4}\), \(a_*=9.010852311502157306\ldots\). Thus the tuned-box criterion is the edge-gap plus effective-multiplicity budget; the naive edge condition \(\tau m_{\rm phys}\ge a_*+\varepsilon\) is sufficient iff \(M_{\rm eff}\le e^\varepsilon\) (sharp fixed-rank threshold \(a_*+\log R\) for \(R\) excited states).

2. **Independent certified rerun: all checks PASS (`CERTIFIED` computation).** `repro_c05.py` uses only Python standard-library exact rational interval arithmetic (outward rounding plus explicit Taylor/atanh/geometric remainders), reads no files, and exits 0 with 0 failures. It independently reproduces: constants and thresholds; exact master identity on rational spectra; the sharp rank/purity bounds; the 15-state Markov-kernel counterexample; the exact 2D \(\mathbb Z_2\) two-state threshold; the exact 2D SU(2) heat-kernel multiplicity gap; the free massive scalar-gas threshold with certified momentum tail; and the single-plaquette adaptive-truncation boundary/tail certificate at \(\beta=10\).

3. **Quantitative multiplicity gaps certified.** In the exact 2D SU(2) Wilson heat-kernel box, at \(x=a_*\) the edge criterion \(\tau m_{\rm phys}\ge a_*\) holds with equality yet \(B^\circ\) fails: \(X(a_*)-c=3.667002\ldots\times10^{-11}>0\), because \(M_{\rm eff}(a_*)=3.0041914\ldots\times10^{-7}>0\). The true threshold is \(x_B\in[9.0108526,9.0108527]\), with exact deficit \(x_B-a_*=\log(1+M_{\rm eff}(x_B))\in[3.0,3.02]\times10^{-7}\). In the free massive scalar gas on \((2s)^3\times s\), the certified root is \(ms_*\in[12.23745,12.23746]\), with \(M_{\rm eff}\approx25.19\) and \(X_{\rm scalar}(a_*)=2.042663\ldots\times10^{-3}>16c\).

4. **Counterexamples certified.** A 16-state strictly positive symmetric Markov kernel has a 15-state excited spectrum obeying the gap, the sharp pointwise profile, all higher-moment bounds through \(k=6\), and all-twist identities, while \(M(1)/\delta=1.2479724\ldots>1\). The strictly positive kernel bound \(\min_{ij}B_{ij}\ge1/16-M(1)>0.062347>0\) is certified. For every fixed \(\varepsilon>0\), choosing \(R>e^\varepsilon\) equal excited weights with \(b=e^{-(a_*+\varepsilon)}\) gives a strictly positive symmetric primitive kernel with \(d_{\rm edge}=a_*+\varepsilon\) and \(S=R\delta e^{-\varepsilon}>\delta\), refuting any fixed-\(\varepsilon\) edge-only criterion uniformly in state count.

5. **Actual 4D SU(2) Wilson status: `OPEN`.** The package isolates and re-verifies exact algebra and model/testbed certificates only; it does not assert an actual 4D Wilson proof of \(B^\circ\), \((B_{\rm tun})\), or a mass gap. The missing input remains a cutoff-uniform finite-box spectral/trace bound (equivalently a uniform \(M_{\rm eff}\) or trace bound on one tuned box).

## 1. Proof of the tuned-box identity and sharp multiplicity bounds

Let \(b_j\in(0,1]\) be the excited box-time weights, sorted \(b_1\ge b_2\ge\cdots>0\), \(S=\sum_{j\ge1}b_j\), \(d_B=-\log S\), \(d_{\rm edge}=-\log b_1\), \(M_{\rm eff}=S/b_1=1+\sum_{j\ge2}(b_j/b_1)\). Then \(\log S=\log b_1+\log M_{\rm eff}\), proving \(d_B=d_{\rm edge}-\log M_{\rm eff}\). Since \(X=\log(1+S)\le c\iff S\le e^c-1=\delta=e^{-a_*}\), \(B^\circ\iff d_B\ge a_*\). This proves the displayed identity and both implications.

- **Fixed rank \(R\).** \(M_{\rm eff}\in[1,R]\), with maximum \(R\) iff the \(R\) excited weights are equal. Hence \(d_{\rm edge}\ge a_*+\log R\) is sufficient for every \(R\)-state positive spectrum, and sharp: for \(R>e^\varepsilon\), \(d_{\rm edge}=a_*+\varepsilon\) gives \(S=R e^{-d_{\rm edge}}=R\delta e^{-\varepsilon}>\delta\).
- **Purity.** With \(p_j=b_j/S\) and \(H_2(p)=-\log\sum p_j^2\), \(S^2/\sum b_j^2=e^{H_2(p)}\), so \(S\le\delta\iff \frac12H_2(p)+\frac12\log\sum b_j^2\le\log\delta\). Under \(X\le c\), finite rank \(R\) gives the sharp purity bound \(1-Q\le M_R(\delta)=(2\delta+(1-1/R)\delta^2)/(1+\delta)^2\); certified values give \(M_1(\delta)=0.0002440959\ldots>1/4097\) and \(M_\infty(\delta)<1/4096\).
- **Tuned-box reading.** \(d_{\rm edge}=sE_1=\tau m_{\rm phys}\) in continuum units, and \(M_{\rm eff}\) is the exact excited multiplicity including momentum and flux towers. No zero-free strip enters this identity; a family with arbitrary fixed strip width can realize either sign of \(B^\circ\) by changing the gap/amplitude.

## 2. Certified numerical summaries (`NUMERICAL`/`CERTIFIED`, exact rational intervals)

| Quantity | Certified enclosure / value |
|---|---|
| \(\delta=e^{1/8192}-1\) | \(1.2207776338377107650\ldots\times10^{-4}\) |
| \(a_*=\log(1/\delta)\) | \(9.01085231150215730609\ldots\) |
| \(\delta^{1/32}\) | \(0.7545836530640786\ldots\) |
| \(\sqrt{a_*/2}\) | \(2.1225989154221008\ldots\) |
| 2D \(\mathbb Z_2\) threshold \(s_*\) | \(\sqrt{a_*/2}\), with \(X(s_*)=1/8192\), \(X(s_*-10^{-9})>1/8192\) |
| 2D SU(2) \(x_B\) | \(x_B\in[9.0108526,9.0108527]\); \(F(x):=x-\log(1+M_{\rm eff}(x))\) obeys \(F(9.0108526)<a_*<F(9.0108527)\) |
| 2D SU(2) at \(x=a_*\) | \(M_{\rm eff}(a_*)=3.0041914569\ldots\times10^{-7}\); \(X(a_*)-c\ge3.66700207888\times10^{-11}>0\) |
| 2D SU(2) deficit | \(\log(1+M_{\rm eff}(x_B))\in[3.0,3.02]\times10^{-7}\) |
| free scalar gas \(ms_*\) | \(ms_*\in[12.23745,12.23746]\); \(X(12.23745)>c>X(12.23746)\); \(X(a_*)>16c\) |
| free scalar \(M_{\rm eff}\) at threshold | \(25.19386\ldots\) |
| single-plaquette boundary at \(\beta=10\) | \(q_{21}(\pi)<0\) (certified), \(q_{22}(\pi)>0\) (certified); \(\delta_{22}(10)\le0.8403805291<1\) |
| Lemma T constant | \(\eta_{22}(10)\le2.3600243951\times10^{-9}<2.4\times10^{-9}\) |

For the free scalar gas, the exact thermal trace is \(X_{\rm scalar}(ms)=\sum_{n\in\mathbb Z^3}-\log(1-e^{-\sqrt{(ms)^2+\pi^2|n|^2}})\); the engine uses exact shells for \(|n_i|\le12\) plus the explicit tail bound \(2\sum_{|n|\ge13}(24r^2+2)e^{-\pi r}\) (with \(r=|n|_\infty\)), certifying the bracket. The momentum cutoff \(K=12\) shifts the float root by less than \(10^{-7}\) from \(K=8\), confirming the inherited six-digit constant \(12.237453\) to the stated precision.

## 3. Counterexample certificate (positive kernel, gap, profile, moments, twists)

Take \(s=1\), \(m=9.5\), \(\Delta=3\), \(c_0=1/2\), continuous majorant \(N_{\rm cont}(E)=c_0\delta(e^E-e^m)\) on \([m,m+\Delta]\), total mass \(15.5635451\ldots\) (15 states), quantile energies \(E_k=\log(e^m+k/(c_0\delta))\), \(b_k=e^{-E_k}\), \(k=1,\ldots,15\). Certified intervals give:
\[
E_1=10.300339905>a_*,\quad E_{15}=12.464987611,\quad
M(1)=1.5234967932\ldots\times10^{-4}=1.2479724\,\delta>\delta,
\]
the worst pointwise profile ratio is \(0.4742194<1\), and \(M(k)<\delta^k\) for \(k=2,\ldots,6\). Let \(D=16\), \(e_0=D^{-1/2}\mathbf1\), and \(q_1,\ldots,q_{15}\) an orthonormal Helmert basis of \(e_0^\perp\); set
\[
B=\frac1D\mathbf1\mathbf1^\top+\sum_{k=1}^{15}b_kq_kq_k^\top .
\]
Then \(B\) is symmetric, row sums are \(1\), Perron vector is \(\mathbf1\), spectrum is \(\{1,b_1,\ldots,b_{15}\}\), and every entry satisfies \(B_{ij}\ge1/16-\sum_kb_k\ge1/16-M(1)>0.062347>0\). Hence \(B\) is strictly positive (positivity improving) yet fails the tuned-box trace target. This proves that positivity, reflection positivity, sharp gap, pointwise profile, all higher-moment bounds, and all-twist identities cannot by themselves imply the trace bound; an additional uniform rank/entropy/trace estimate is necessary.

## 4. Adaptive truncation interface and transfer lemma

For a class function \(f=\sum_{n\ge0}f_n\chi_n\) on SU(2) and the single-plaquette character density, the additive truncation error is exactly bounded by
\[
|E_q[f]-E_{q_N}[f]|\le\eta_N(\beta)\|f\|_2,\qquad
\eta_N(\beta)=\Big(\sum_{n>N}(n+1)^2r_n(\beta)^2\Big)^{1/2},
\]
with \(\eta_N\) the exact \(L^2\) operator norm. With \(q=\beta/[2(N+2)]\),
\[
\eta_N^2\le r_{N+1}^2\left[\frac{(N+2)^2}{1-q^2}+\frac{2(N+2)q^2}{(1-q^2)^2}+\frac{q^2(1+q^2)}{(1-q^2)^3}\right],
\qquad
\delta_N=e^\beta\sum_{n>N}(n+1)^2c_n<1\Rightarrow q_N>0.
\]
The engine independently certifies \(q_{21}(\pi)<0\), \(q_{22}(\pi)>0\) (using \(\chi_n(\pi)=(-1)^n(n+1)\)), \(\delta_{22}(10)<1\), and the geometric majorant \(\eta_{22}(10)<2.4\times10^{-9}\). For consuming a certified truncated spectrum with additive trace error \(\tau\): if \(S_{\rm trunc}+\tau\le\delta\), then the exact tuned box satisfies \(B^\circ\) with margin \(a_*+\log(S_{\rm trunc}+\tau)\ge0\); if \(S_{\rm trunc}-\tau\ge\delta\), then \(B^\circ\) fails. This is the exact interface for adaptive truncation input from the character-series workstream.

## 5. Reproducibility manifest and audit notes

- **Command:** `python3 repro_c05.py`; zero arguments, deterministic; exit code 0 iff all checks pass.
- **Dependencies:** Python 3 standard library only (`fractions`, `math`, `decimal`, `json`, `hashlib`, `os`, `sys`, `random`); no network, no external files, no non-stdlib requirements.
- **Runtime:** seconds on a laptop; all arithmetic in certified rational intervals except explicitly labelled float bracket locators (which are then certified by rational endpoints).
- **Checks:** transcript `repro.log` ends with `FAIL count = 0` and `ALL CHECKS PASS`.
- **Flagged inherited constants:** none of the tested constants \(c,\delta,a_*,\sqrt{a_*/2},\delta^{1/32},x_B,ms_*,\delta_{22}(10),\eta_{22}(10)\) disagrees with the values quoted in the prior archive; the scalar-gas \(K=8\) vs \(K=12\) cutoff shift is \(<10^{-7}\). One common sign pitfall is noted: at \(\theta=\pi\), \(\chi_n(\pi)=(-1)^n(n+1)\), so the boundary sum carries \((n+1)^2\), not \((n+1)\).

## 6. Labels

- `PROVED`: tuned-box master identity, fixed-rank sharp threshold, purity formulas, Lemma T operator norm, counterexample positivity bound.
- `CERTIFIED COMPUTATION`: all interval enclosures in Sections 2 and 4 (`NUMERICAL` displayed values are rounded from rational intervals).
- `COUNTEREXAMPLE`: 15-state positive Markov kernel; fixed-\(\varepsilon\) equal-weight primitive kernel family.
- `OPEN`: actual 4D SU(2) Wilson \(B^\circ\)/\((B_{\rm tun})\) and any 4D mass-gap claim; no actual-Wilson theorem is claimed here.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
