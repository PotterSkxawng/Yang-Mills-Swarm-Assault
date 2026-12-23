# report REPORT - Complete twist-subset LP, anisotropic twist selection, and exact flux-vacuum switching

**Slot:** report (Campaign C04, Proof/Breach 2) · **Wave:** report
**Inputs:** report `PRINCIPAL_FLUX`; report `TRACE_TWIST`; report `REPORT.md`; report `FLUX_MOMENTS`; report `TWIST_SERIES`; README/assignment.

## 0. Verdict

1. **Complete sharp twist-subset LP for arbitrary (non-cubic) boxes (`PROVED`, finite `N`).** For positive centre-graded transfer data with twist ratios `r_k` (\(k\in K=\mathbb Z_2^3\setminus\{0\}\)) and flux probabilities \(p_e\), the exact sharp constant \(K_S:=\max\{\sum_{e\ne0}w_e: w_e\ge0,\ 2\sum_{e:k\cdot e=1}w_e\le1\ \forall k\in S\}\) is classified for all \(2^7=128\) subsets \(S\). Blindness is exactly \(\operatorname{rank}_{\mathbb F_2}S<3\) (35 subsets: all \(|S|\le2\) plus the 7 Fano lines \(\Rightarrow K_S=\infty\)). Every spanning subset has one of six \(\mathrm{GL}(3,2)\)-orbits:
\[
\begin{array}{c|cccccc}
S\text{ orbit} & 3\text{-basis} & 4\text{-line} & 4\text{-cap} & 5\text{-set} & 6\text{-set} & 7\text{-set}\\ \hline
\text{count} & 28 & 28 & 7 & 21 & 7 & 1\\
K_S & 3/2 & 5/4 & 1 & 1 & 1 & 7/8
\end{array}
\]
Thus an arbitrary non-cubic box needs \(r_k\ge r_{\rm req}(S;A):=1-\frac{\delta-A}{K_S(1+\delta)}\) for all \(k\in S\) together with \(z\le A\) to force \(X_N\le c\) (\(\delta=e^c-1\), \(c=1/8192\)); at \(A=0\): \(K=3/2\Rightarrow r\ge0.999918624759\), \(K=5/4\Rightarrow0.999902349710\), \(K=1\Rightarrow0.999877937138\), \(K=7/8\Rightarrow0.999860499586\). All are sharp in the positive-sector class (vertices listed in `checks.log` line 5-10) and strictly refine report's endpoint-only “three basis / all seven” statement: in particular the two 4-element spanning orbits have different constants \(5/4\) vs \(1\). Adding constraints shrinks \(K\) along it.

2. **Anisotropic Walsh dictionary and failure of the cubic one-axial shortcut (`PROVED` algebra; exact finite Z₂ counterexample to the shortcut, not to 4D SU(2) Wilson).** For any rectangular box, with \(d_{e_i}:=1-r_{e_i}\) for the three axial twists,
\[
d_{e_i}=2P(e_i=1)=2\sum_{e:e_i=1}p_e,\qquad
p_{\rm flux}=1-p_0\le\frac12\sum_{i=1}^3 d_{e_i}\le\frac32\max_i d_{e_i},
\]
and full inversion \(p_e=\frac18\sum_k(-1)^{e\cdot k}r_k\). The cubic single-axis inequality \(p_{\rm flux}\le\frac32d_{e_1}\) (report Theorem 1.1) **requires permutation isospectrality and is false on anisotropic boxes**: exact 3+1D Z₂ transfer matrix on `2×1×1`, \(\beta=0.5\), time \(n=8\) gives \(p_0=0.87297780\), \(p_{\rm flux}=0.12702220\), \(r_{(1,0,0)}=0.99999135\) (\(1.5\,d_{100}=1.30\times10^{-5}\ll p_{\rm flux}\)), while the universal marginal bound holds: \(r_{(0,1,0)}=r_{(0,0,1)}=0.86866966\), \(\frac12\sum_i d_i=0.131334\ge p_{\rm flux}\). All seven twists and all Walsh identities check to \(<10^{-15}\).

3. **Exact two-gap flux-vacuum switching (`PROVED` spectral lemma).** For positive sector data with neutral trace \(1+B e^{-ms}\) and one flux sector \(A e^{-\Delta s}\),
\[
p_f(s)=\frac{Ae^{-\Delta s}}{1+Be^{-ms}+Ae^{-\Delta s}},\qquad
\frac{d}{ds}\log p_f(s)=\frac{-\Delta+(m-\Delta)Be^{-ms}}{1+Be^{-ms}+Ae^{-\Delta s}}.
\]
Hence \(p_f\) has a unique interior maximum \(s_*>0\) iff \(m>\Delta\) and \(B>\Delta/(m-\Delta)\), with \(s_*=\frac1m\log\!\bigl(B(m-\Delta)/\Delta\bigr)\); otherwise it is monotone. Thus flux probability (and any twist combination not monotone in the same sign) can rise then fall with time/aspect; neither flux weights nor twist ratios can be extrapolated across \(s\) by monotonicity alone. Numeric check in `checks.log` §17: \(A=0.4,B=20,\Delta=0.1,m=0.5\): \(s_*=8.764053\), \(p_f(0)=0.0186916<p_f(s_*)=0.1175499\). The same mechanism is exact in the finite Z₂ model: `2×2×1`, \(\beta=0.5\), \(p_{(0,0,1)}(n)=0.216029,0.359914,0.423094,0.440339,0.439497,0.432160,\ldots,0.330199\) for \(n=1,2,3,4,5,6,\ldots,16\), peaking at \(n=4\) while \(p_0(n)\) rises monotonically \(0.22409\to0.66980\).

4. **Exact anisotropic strong-coupling / torelon selection and twist selectivity (`PROVED` transfer identities; certified finite Z₂ data).** On `2×2×1` at \(\beta=0.5\), the exact per-time sector gaps are \(\Delta_{(0,0,1)}=0.044205\), \(\Delta_{(1,0,0)}=\Delta_{(0,1,0)}=1.020219\), all other sectors larger; the lightest flux is the shortest-cycle torelon. Consequently twists with \(k_z=1\) see it while \(k_z=0\) do not: at \(n=16\), \(r_{(0,0,1)}=0.339602\), \(r_{(1,1,1)}=0.000288\) (from report data/n8), whereas \(r_{(1,0,0)}=r_{(0,1,0)}=r_{(1,1,0)}=1\) to \(10^{-6}\). At `2×1×1`, \(\beta=0.5,n=8\), \(r_{(1,0,0)}=0.99999135\) but \(r_{(0,1,0)}=r_{(0,0,1)}=0.86866966\), \(r_{(1,1,1)}=0.75458045\). Weak-coupling scaling confirms the law \(\log p_e/\log\tanh\beta\to n\sum_i L_i e_i\) as \(\beta\to0\): `2×2×1`, \(n=4\): \(p_{(0,0,1)}\) exponent \(3.592\) at \(\beta=0.03\to4=nL_z\), \(p_{(1,0,0)}\) exponent \(7.802\to8=nL_x\); \(n=8\): \(7.548\to8\), \(15.802\to16\). Thus anisotropy transfers twist control from a single axial twist to the specific directions carrying the lightest flux; no one-twist certificate is universal without cubic symmetry.

## 1. Details / logical status

- **`PROVED` (finite-\(N\)/operator algebra and finite transfer matrices):** complete \(\mathrm{GL}(3,2)\) LP classification and sharp thresholds; anisotropic marginal identities \(d_{e_i}=2P(e_i=1)\), \(p\le\frac12\sum_i d_i\); two-gap switching criterion and peak formula; exact Z₂ transfer-matrix identities and tabulated eigenvalues/probabilities/twists; strong-coupling exponent law (leading order).
- **`COUNTEREXAMPLE` (finite 3+1D Z₂ toy class only):** cubic one-axial inequality \(p\le\frac32d_{e_1}\) fails on anisotropic `2×1×1`; also the strict window \(r\in[r_{\min},r_{\rm all})\) and blindness of non-spanning twist subsets survive arbitrary boxes. Not counterexamples to actual 4D SU(2) Wilson.
- **`NUMERICAL`:** all finite Z₂ eigenvalues, gaps, probabilities, twist ratios, exponents (double precision Jacobi; logs in directory).
- **`OPEN`:** anything unconditional for actual 4D SU(2) Wilson along \(\beta_N\to\infty\) at the principal box (\(X_N\le c\), actual \(z,r_k,p_e\), sector-resolved (P), \((B^\circ)\)/E); the present work proves exact structural/LP/testbed results only.

**Reproduce:** `cd the working archive && python3 checks.py` (LP exact table, thresholds, switching lemma; ends `ALL CHECKS PASSED`); `python3 lp_subsets.py`; `python3 quick.py`; `python3 explore_scaling.py`. No third-party packages; no writes outside this directory; `the public repository` untouched.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
