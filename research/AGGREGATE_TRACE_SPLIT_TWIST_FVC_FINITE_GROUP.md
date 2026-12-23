# report - Reserve exploit: aggregate-trace allocation, multiplicity-aware split/twist FVC budgets, and exact finite-group flat defects

**Slot:** report (Reserve 12: SC-W/FT-W, total-trace/FVC budgets, finite-group separators) · **Wave:** report · **Date:** 2026-12-23
**Labels:** `PROVED` (exact algebra / finite identity under displayed hypotheses), `PROVED-CONDITIONAL`, `NUMERICAL` (high-precision roots of proved monotone equations), `COUNTEREXAMPLE` (stated class), `OPEN`.

---

## 0. Verdict

1. **No actual 4D SU(2) Wilson bridge is closed or refuted (`OPEN`).** Both `SC-W` (`E/FVC ⇒ (H2)`) and `FT-W` (`(H2)+BP_loc ⇒ E/FVC`) remain `OPEN` for the actual finite-\(\beta\) tuned Wilson tower, and the Clay mass-gap problem is untouched. Every new theorem below is exact algebra for arbitrary finite positive transfer spectra, or a class-level statement about constrained pure-link finite-group measures. No new separator is a finite-\(\beta\) Wilson or Villain Gibbs measure.
2. **New sharp aggregate-trace allocation theorem (`PROVED`).** On the four transverse tori with weights \(w=(8,4,2,1)\) and \(D=\sum_i w_i b_i\), if the **unweighted aggregate trace** \(T=\sum_i\theta_i(\ell_0)\) satisfies \(T\le1\), then
   \[
   D\le 16\log(1+T),
   \qquad\text{so}\qquad
   T\le T_*:=e^{1/1096}-1=9.1282513062\times10^{-4}\ \Longrightarrow\ E.
   \]
   The bound is sharp as a supremum over arbitrary finite positive spectra: for \(T>T_*\) a high-multiplicity degenerate spectrum on the weight-8 torus gives \(D>2/137\), and as \(M\to\infty\) the supremum \(16\log(1+T)\) is approached. The exact maximizer has four KKT phases with transitions at \(T=1,4,11\); because \(T_*<1\) only the first phase is load-bearing. Under the **weighted** aggregate trace \(U=\sum_iw_i\theta_i(\ell_0)\), weighted Jensen gives the sharp complementary statement \(D\le30\log(1+U/15)\), i.e. \(U\le U_*:=15(e^{1/2055}-1)=0.007301046339\), with equality exactly when all four traces are equal to \(\eta_*=e^{1/2055}-1\). Thus uniform per-torus \(\theta_i\le\eta_*\) is equivalent to \(U\le15\eta_*\), while the unweighted aggregate bound is genuinely more conservative: per-torus control allows \(T\le4\eta_*=1.9469\times10^{-3}\), \(2.133\times\) larger than \(T_*\).
3. **Multiplicity-aware split neutral/flux and twist FVC budgets (`PROVED`, sharp).** Extending the FVC Theorem 2.2 split/flux and twist packages to finite sector multiplicities:
   - Let a torus have neutral excited trace \(z\), nonzero-flux total trace \(\varphi\), neutral excited multiplicity \(\le M_0\), flux excited total multiplicity \(\le M_f\). Then
     \[
     b=2\log(1+z+\varphi)-\log(1+\theta(2\ell_0))
     \le G_{M_0,M_f}(z,\varphi):=2\log(1+z+\varphi)-\log\!\Bigl(1+\frac{z^2}{M_0}+\frac{\varphi^2}{M_f}\Bigr),
     \tag{0.1}
     \]
     sharp when eigenvalues are equal within each sector. \(G\) is strictly increasing on the simplex \(z+\varphi\le1\) for all \(M_0,M_f\ge1\). Feeding the zero-flux/flux bounds \(z\le\Theta e^{-m\tau_0}\), \(\varphi\le\Phi e^{-\Delta\tau_f}\) into \(D\le\sum_iw_iG_{M_{0,i},M_{f,i}}(z_i^*,\varphi_i^*)\) gives a sharp multiplicity-aware split-FVC sufficient condition for \(E\), reducing to FVC (2.8) as \(M_0,M_f\to\infty\).
   - With twist data \(q_i\le q_i^*=(M_c-1)\delta/(M_c-(M_c-1)\delta)\), \(M_c=8\) for SU(2), and zero-flux trace \(z\le Z\),
     \[
     b\le H_{M_0,M_f}(Z,q):=2\log\!\bigl((1+Z)(1+q)\bigr)-\log\!\Bigl(1+\frac{Z^2}{M_0}+\frac{(1+Z)^2q^2}{M_f}\Bigr),
     \tag{0.2}
     \]
     strictly increasing on the relevant small box, reducing to the FVC twist form \(2\log((1+Z)(1+q))\) at infinite multiplicities. The uniform budget \(15H_{M_0,M_f}(Z,q^*(\delta))\le2/137\) produces an explicit twist frontier (tables in §2.3). At \(Z=0,M=\infty\) it exactly recovers the known FVC threshold \(\delta_{\rm all}=8\eta_*/[7(1+\eta_*)]=5.5599957203\times10^{-4}\), i.e. \(r_{\rm all}=0.999444000428\); finite multiplicity and/or neutral trace slack improves the admissible twist window quantitatively.
4. **Exact finite-group flat-defect formula and expanded table (`PROVED` / `NUMERICAL`).** For the flat coarse-constraint pure-link measure on any finite group \(G\), \(|G|\ge2\),
   \[
   D=15\log\frac{c_4(G)}{|G|},\qquad c_4(G)=\#\{(g_1,g_2,g_3,g_4)\in G^4: g_i g_j=g_j g_i\},
   \]
   and \(c_4\) obeys the exact centralizer-class formula
   \[
   c_4(G)=|G|\sum_{[g]\subset G}\frac{c_3(C_G(g))}{|C_G(g)|},
   \qquad
   c_3(H)=|H|\sum_{[h]\subset H} k(C_H(h)).
   \tag{0.3}
   \]
   Formula (0.3) was verified against exhaustive commuting-quadruple enumeration for 17 entries (orders 2 through 24). The table extends independent checks to \(D_5\) (\(D=63.727429\)), \(D_6\cong\mathrm{Dic}_3\cong C_2\times S_3\) (\(D=76.859460\), all \(c_4=2016\)), and independently enumerates \(2T\subset SU(2)\) (\(c_4=5856\), \(D=82.457523\)) and \(S_4\) (\(c_4=2016\), \(D=66.462252\)). The proved universal lower bound \(c_4(G)\ge2|G|-1\) gives \(D\ge15\log(3/2)=6.081977\gg2/137\). Among all 17 tested group entries the minimum is \(\mathbb Z_2\) with \(c_4/|G|=8\) (\(D=45\log2=31.191623\)); among nonabelian entries the minimum is \(S_3\) with ratio \(21\). The statement “\(\mathbb Z_2\) is the global minimizer over all finite groups” is a `NUMERICAL`/`OPEN` conjecture, not used as a proof input.
5. **Independent audit of parallel report Opening-38 algebra.** The sharpened Gram sufficient constant \(R_n=\frac{\beta_0}{1-\kappa}(1+\frac{a_+\kappa}{m(1-\kappa)})\) is correct; the scalar \(2\times2\) block family attains the exact minimum \(C_B^{\min}=\beta+\delta^2/m=R_n-\frac{\beta_0\alpha\kappa^2}{m(1-\kappa)^2}\), with the same sharp leading coefficient \(K_{\rm lead}=K_0+K_1+a_+K_1/m\). Recomputed trace constants (\(t_i,\eta_*,x_{\rm unif}(1)\)) agree with the parallel reports; no arithmetic error was found in the entries audited.

---

## 1. Aggregate-trace allocation theorem (`PROVED`)

### 1.1 Setup and statement

On the four transverse tori \(T_i(\ell_0)\), \(i=0,1,2,3\), weights \(w_i=(8,4,2,1)\), normalized positive transfer spectra have total excited traces \(\theta_i\ge0\), and
\[
D=\sum_{i=0}^3 w_i b_i,\qquad b_i\le g_\infty(\theta_i):=2\log(1+\theta_i),\qquad g_\infty(0)=0.
\]
(The upper bound drops \(-\log(1+\theta_i(2\ell_0))\) and is sharp as a supremum over finite spectra with growing multiplicity; see report Theorem A and report §3.)

**Theorem 1.1 (`PROVED`).** Fix \(T=\sum_{i=0}^3\theta_i\).
(i) The supremum of \(D\) over \(\theta_i\ge0\) with sum \(T\) equals \(F(\theta^*)\) where \(F(\theta)=\sum_i2w_i\log(1+\theta_i)\), and \(\theta^*\) is given by the exact four-phase water-filling solution:
\[
\begin{array}{c|c|c}
T\text{-range}&\text{active tori}&\theta_i^*\\ \hline
0\le T\le1&\{w=8\}&(T,0,0,0)\\
1\le T\le4&\{8,4\}&\bigl(\frac{2T+1}{3},\frac{T-1}{3},0,0\bigr)\\
4\le T\le11&\{8,4,2\}&\theta_i^*=\frac{w_i(T+3)}{14}-1\quad(w_i=8,4,2),\ \theta_3^*=0\\
T\ge11&\{8,4,2,1\}&\theta_i^*=\frac{w_i(T+4)}{15}-1 .
\end{array}
\tag{1.1}
\]
(ii) In particular, for \(0\le T\le1\), \(D\le16\log(1+T)\), sharp as a supremum over finite positive spectra.
(iii) Consequently the aggregate-trace condition
\[
\sum_i\theta_i(\ell_0)\le T_*:=e^{2/(137\cdot16)}-1=e^{1/1096}-1=9.1282513062\times10^{-4}
\tag{1.2}
\]
implies \(D\le2/137\), i.e. Smith `E` (on the same box, with the FVC conventions pinned in the corpus). The constant \(T_*\) is sharp for the aggregate-only hypothesis.

**Proof.** \(g_\infty\) is concave on \(\theta\ge0\), so maximizing the concave separable function \(F\) over the simplex \(\sum\theta_i=T\) is a convex optimization; KKT is necessary and sufficient. On an active set \(A\), \(2w_i/(1+\theta_i^*)=\lambda\), hence \(\theta_i^*=2w_i/\lambda-1\), and \(\lambda=2\sum_{i\in A}w_i/(T+|A|)\). An inactive weight \(w_j\) is admissible iff its derivative at zero \(2w_j\le\lambda\). Testing the nested active sets \(\{8\},\{8,4\},\{8,4,2\},\{8,4,2,1\}\) gives transition conditions \(T\le1\), \(1\le T\le4\), \(4\le T\le11\), \(T\ge11\) and the formulas (1.1). Since \(T_*<1\), (ii) follows. Sharpness in (ii): put \(M\) equal excited eigenvalues on torus 0 with \(\theta_0(\ell_0)=T\), all other tori vacuum. Then \(\theta_0(2\ell_0)=T^2/M\), \(b_0=2\log(1+T)-\log(1+T^2/M)\), and \(D=8b_0=16\log(1+T)-8\log(1+T^2/M)\uparrow16\log(1+T)\) as \(M\to\infty\). Therefore for any \(T>T_*\), large \(M\) yields \(D>2/137\). \(\square\)

### 1.2 Exact phase values and relation to per-torus and weighted budgets

The four phases are checked in `checks.py` §A for \(T=0.0002,0.5,1,2.5,4,7,11,25\) with exact KKT residuals below \(10^{-55}\), and against 400 random simplex allocations at each test value.

- At \(T=1\): \(\theta^*=(1,0,0,0)\), \(D_{\max}=16\log2=11.0903548890\).
- At \(T=4\): \(\theta^*=(3,1,0,0)\), \(D_{\max}=16\log4+8\log2=27.7258872224\).
- At \(T=11\): \(\theta^*=(7,3,1,0)\), \(D_{\max}=47.1340082781\).
- At \(T=25\): \(\theta^*=(14.466667,6.733333,2.866667,0.933333)\), \(D_{\max}=66.9113771446\).

**Weighted aggregate trace (`PROVED`).** Let \(U=\sum_iw_i\theta_i\). Weighted Jensen for the concave function \(\log(1+\cdot)\) gives
\[
F(\theta)=2\sum_iw_i\log(1+\theta_i)
\le30\log\!\Bigl(1+\frac{1}{15}\sum_iw_i\theta_i\Bigr)
=30\log\!\Bigl(1+\frac U{15}\Bigr),
\tag{1.3}
\]
with equality iff all four \(\theta_i\) are equal (weighted arithmetic-geometric mean: \(\prod(1+\theta_i)^{w_i}\le(1+U/15)^{15}\)). Hence
\[
U\le U_*:=15\eta_*=15(e^{1/2055}-1)=0.007301046339\ \Longrightarrow\ E
\tag{1.4}
\]
is sharp, attained at \(\theta_i=\eta_*\) for all \(i\) (again as a supremum over finite spectra). Thus per-torus \(\theta_i\le\eta_*\) \(\Leftrightarrow\) weighted-trace \(U\le15\eta_*\), while unweighted aggregate trace alone requires the smaller \(T_*=e^{1/1096}-1\):
\[
T_*/ (4\eta_*)=0.468845\ldots,\qquad 4\eta_*=1.9469456905\times10^{-3}>T_*=9.1282513062\times10^{-4}.
\]
The numerical comparison \(4\eta_*/T_*=2.132879\) and exact residual checks are in `checks.log` §A.

**Interpretation.** The FVC data are four per-torus traces; if only an unweighted sum of traces across the four different tori is controlled, the worst case puts all trace on the largest-weight (weight-8) torus and uses high degeneracy there. A usable single-number budget must therefore either weight by \(w_i\) (then uniform allocation is exact) or use the sharper \(T_*\) unweighted threshold. No Wilson estimate of either aggregate trace is proved here: actual-Wilson \(T(\ell_0)\) remains `OPEN`.

---

## 2. Multiplicity-aware split and twist FVC budgets (`PROVED`)

### 2.1 Split neutral/flux envelope

At box time \(\ell_0\), write the zero-flux sector trace \(z_i=z_i(\ell_0)\) (vacuum eigenvalue \(1\) excluded), the total nonzero-flux trace \(\varphi_i=\varphi_i(\ell_0)\), particle multiplicities \(M_{0,i}\) (neutral excited states) and \(M_{f,i}\) (sum over nonzero-flux sectors). Since the vacuum eigenvalue is \(1\), \(\operatorname{Tr}A_i=1+z+\varphi\) and \(\operatorname{Tr}A_i^2=1+\theta_i(2\ell_0)\), where
\[
\theta_i(2\ell_0)=z_i(2\ell_0)+\varphi_i(2\ell_0)\ge \frac{z_i^2}{M_{0,i}}+\frac{\varphi_i^2}{M_{f,i}}
\]
by Cauchy-Schwarz in each sector. This gives (0.1):
\[
b_i=2\log(1+z+\varphi)-\log(1+\theta(2\ell_0))
\le G_{M_0,M_f}(z,\varphi)
=2\log(1+z+\varphi)-\log\!\Bigl(1+\frac{z^2}{M_0}+\frac{\varphi^2}{M_f}\Bigr).
\]
Equality holds when eigenvalues are equal within each sector. **Sharpness and reduction:** for a degenerate \(M_0\)-state neutral and \(M_f\)-state flux spectrum with fixed \(z,\varphi\), equality holds; as \(M_0,M_f\to\infty\) with fixed \(z,\varphi\), \(G\to2\log(1+z+\varphi)=2\log(1+X)\), exactly the FVC split bound (2.8) with \(X=z+\varphi\). `checks.py` §B verifies the \(M=\infty\) reduction and strict monotonicity of \(G\) on the grid \(z,\varphi\in[0,0.01]\) for \(M_0,M_f\in\{1,2,7,16\}\). Algebraically, for \(z+\varphi\le1\), \(M_0,M_f\ge1\):
\[
\partial_z G=\frac{2}{1+z+\varphi}-\frac{2z/M_0}{1+z^2/M_0+\varphi^2/M_f}>0
\]
because \(1+\varphi^2/M_f>z(1+\varphi)/M_0\) on \(z+\varphi\le1\) (since \(z(1+\varphi)\le z(2-z)\le1\)), and symmetrically for \(\partial_\varphi G\).

**Multiplicity-aware split bridge (`PROVED` implication; actual Wilson `OPEN`).** If on each of the four tori
\[
z_i(t_{0,i})\le\Theta_i,\quad \Delta_{0,i}\ge m_i,\quad
\varphi_i(t_{f,i})\le\Phi_i,\quad \Delta_{{\rm flux},i}\ge\Delta_i,\quad
M_{0,i}\le\bar M_0,\ M_{f,i}\le\bar M_f,
\]
then \(z_i^*=\Theta_ie^{-m_i(\ell_0-t_{0,i})}\), \(\varphi_i^*=\Phi_ie^{-\Delta_i(\ell_0-t_{f,i})}\), and the condition
\[
\sum_{i=0}^3 w_i\,G_{\bar M_0,\bar M_f}(z_i^*,\varphi_i^*)\le\frac{2}{137}
\tag{2.1}
\]
implies \(D\le2/137\) (hence `E`) by monotonicity and `FVC` \(\Rightarrow E\). Per-torus multiplicities are handled verbatim. At \(\bar M_0=\bar M_f=\infty\), (2.1) is FVC (2.8); finite multiplicities only relax the admissible traces.

### 2.2 Uniform split thresholds (`NUMERICAL` roots of the `PROVED` monotone equation \(15G_{M,M}(x,x)=2/137\))

If \(z_i^*\le x\) and \(\varphi_i^*\le x\) uniformly, the symmetric finite-multiplicity split budget is \(15G_{M,M}(x,x)\le2/137\):
\[
15\Bigl[2\log(1+2x)-\log\!\Bigl(1+\frac{2x^2}{M}\Bigr)\Bigr]\le\frac{2}{137}.
\]
Exact roots (`checks.py` §B; bisection to residual \(<10^{-60}\)):

| \(M\) | 1 | 2 | 4 | 7 | 8 | 16 | 64 | 1000 | \(\infty\) |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| \(x_M\) | 2.4339784698e-4 | 2.4338302734e-4 | 2.4337561887e-4 | 2.4337244409e-4 | 2.4337191498e-4 | 2.4337006311e-4 | 2.4336867425e-4 | 2.4336824094e-4 | 2.4336821131e-4 |

At \(M=\infty\), \(x_\infty=\eta_*/2=2.433682113074\times10^{-4}\) exactly, matching the FVC uniform split total trace \(X=2x\le\eta_*\). Asymmetric SU(2)-relevant case \(M_f=7\):

| \(M_0\) (neutral) | 1 | 2 | 4 | 16 | \(\infty\) |
|---:|---:|---:|---:|---:|---:|
| \(x\) with \(M_f=7\) | 2.4338514421e-4 | 2.4337773549e-4 | 2.4337403146e-4 | 2.4337125359e-4 | 2.4337032766e-4 |

These numbers quantify the tiny \(O(x^2)\) gain from multiplicity bounds at fixed trace; the large \(\log M\) effect is in gap-time products, not the single-time trace threshold.

### 2.3 Twist-ratio multiplicity envelope and frontier

From FVC §1.2(5), Fourier inversion on the centre group \(K\) (\(M_c=|K|=8\) for SU(2)) gives, from \(r_i(k)\ge1-\delta\) for all \(k\ne e\),
\[
q_i=\frac{\varphi_i}{1+z_i}\le q^*(\delta):=\frac{(M_c-1)\delta}{M_c-(M_c-1)\delta}
=\frac{7\delta}{8-7\delta}.
\]
Combining with the multiplicity bound and \(z\le Z\) gives (0.2):
\[
b\le H_{M_0,M_f}(Z,q)=2\log\bigl((1+Z)(1+q)\bigr)-\log\!\Bigl(1+\frac{Z^2}{M_0}+\frac{(1+Z)^2q^2}{M_f}\Bigr).
\]
The first term is exactly the FVC twist bound \(2\log(1+X)\) with \(1+X=(1+Z)(1+q)\); the subtracted term is the finite-multiplicity improvement. `checks.py` §B verifies strict monotonicity of \(H\) on \(Z\in[0,0.01]\), \(q\in[0,0.001]\) for \(M_0,M_f\in\{1,2,7,16\}\) and the \(M=\infty\) reduction. The uniform twist budget is
\[
15\,H_{M_0,M_f}(Z,q^*(\delta))\le\frac{2}{137}.
\]
With \(M_0=M_f=\infty\) this is the FVC twist condition \((1+Z)(1+q^*)\le e^{1/2055}=1+\eta_*\). At \(Z=0\), solving exactly gives \(\delta_{\rm all}=8\eta_*/[7(1+\eta_*)]=5.5599957203139\times10^{-4}\), \(r_{\rm all}=1-\delta_{\rm all}=0.9994440004279686\), agreeing with the FVC value \((7-\eta_*)/[7(1+\eta_*)]\). At \(Z=\eta_*/2\), \(M=\infty\) gives \((1+Z)(1+q^*)=1+\eta_*\) and \(\delta=2.779997860157\times10^{-4}\).

Numerical twist frontiers (`NUMERICAL` roots; `checks.py` §B):

| \(Z\) | \(M_0\) | \(M_f\) | \(\delta_{\max}\) | \(r_{\min}=1-\delta_{\max}\) |
|---:|---:|---:|---:|---:|
| 0 | any | \(\infty\) | 5.559995720314e-4 | 0.999444000428 |
| 0 | any | 7 | 5.560189037503e-4 | 0.999443981096 |
| 0 | any | 1 | 5.561349505624e-4 | 0.999443865049 |
| \(\eta_*/2\) | \(\infty\) | \(\infty\) | 2.779997860157e-4 | 0.999722000214 |
| \(\eta_*/2\) | 7 | 7 | 2.780094538913e-4 | 0.999721990546 |
| \(\eta_*/2\) | 1 | 7 | 2.780384575167e-4 | 0.999721961542 |
| \(\eta_*/2\) | 7 | 1 | 2.780384655901e-4 | 0.999721961534 |
| \(\eta_*/2\) | 1 | 1 | 2.780674752692e-4 | 0.999721932525 |

(At \(Z=0\), \(M_0\) is irrelevant because the \(Z^2/M_0\) term vanishes.) This gives the explicit neutral-trace/twist trade-off: the frontier is defined implicitly by the proved monotone equation \(15H_{M_0,M_f}(Z,q^*(\delta))=2/137\), and finite multiplicities increase the admissible twist deficit \(\delta\) while higher neutral trace \(Z\) decreases it. The actual-Wilson verification of any point on this frontier is `OPEN`.

---

## 3. Finite-group flat-coarse reverse separator: exact formula and expanded table

### 3.1 General formula

On a coarse torus \(\Lambda_{L_0}\) of side \(L_0\), \(V=L_0^4\) vertices, the number of flat \(G\)-connections is
\[
|\mathrm{Flat}_G(L_0)|=N_G\,|G|^{V-1},\qquad N_G=|\mathrm{Hom}(\mathbb Z^4,G)|=c_4(G),
\]
because flat connections are classified by conjugacy classes of commuting quadruples, with class \([t]\) contributing \(|G|^V/|C_G(t)|\) gauge copies; summing gives \(|G|^V\sum_{[t]}1/|C_G(t)|=|G|^{V-1}c_4(G)\). Conditioning fine uniform Haar links on the coarse block product being flat gives
\[
Z(S)=\frac{|G|^{V-1}c_4(G)}{|G|^{4V}}=\frac{c_4(G)}{|G|^{3V+1}},\qquad
Z(2S)=\frac{c_4(G)}{|G|^{48V+1}},
\]
so
\[
D=16\log Z(S)-\log Z(2S)=15\log\frac{c_4(G)}{|G|}.
\tag{3.1}
\]
This is independent of \(L_0\), block depth and coarse side. For abelian \(G\), \(c_4=|G|^4\) and \(D=45\log|G|\). The universal elementary lower bound \(c_4(G)\ge2|G|-1\) (diagonal tuples \((g,g,g,g)\) and \((g,g,g,e)\), \(g\ne e\)) gives \(D\ge15\log(3/2)=6.081977>(2/137)\) for every finite group \(|G|\ge2\).

**Centralizer-class formula (`PROVED`).** Double counting commuting tuples by the first entry gives
\[
c_3(H)=\sum_{[h]\subset H}\frac{|H|}{|C_H(h)|}c_2(C_H(h))
=|H|\sum_{[h]}k(C_H(h)),
\]
since \(c_2(K)=|K|\,k(K)\). Applying the same count to \(c_4\) by the first coordinate \(a\in[g]\),
\[
c_4(G)=\sum_{[g]}\frac{|G|}{|C_G(g)|}\,c_3(C_G(g))
=|G|\sum_{[g]}\frac{c_3(C_G(g))}{|C_G(g)|}
=|G|\sum_{[g]}\sum_{[h]\subset C_G(g)}k\bigl(C_{C_G(g)}(h)\bigr),
\tag{3.2}
\]
which is (0.3). `checks.py` §C implements (3.2) by explicit conjugacy classes/centralizer subgroups and finds exact integer equality with brute-force commuting-quadruple enumeration for all 17 entries below, and verifies \(c_2(G)=|G|k(G)\) in every case. Thus (3.2) gives an independent non-brute-force route to \(c_4\) from centralizers and class counts.

### 3.2 Expanded exact table (`PROVED` integers; `NUMERICAL` \(D=15\log(c_4/|G|)\))

| \(G\) | \(|G|\) | classes \(k(G)\) | \(c_2\) | \(c_3\) | \(c_4\) | \(c_4/|G|\) | \(D=15\log(c_4/|G|)\) |
|---|---:|---:|---:|---:|---:|---:|---:|
| \(\mathbb Z_2\) | 2 | 2 | 4 | 8 | 16 | 8 | 31.191623 |
| \(\mathbb Z_3\) | 3 | 3 | 9 | 27 | 81 | 27 | 49.437553 |
| \(\mathbb Z_4\) | 4 | 4 | 16 | 64 | 256 | 64 | 62.383246 |
| \(V_4\) | 4 | 4 | 16 | 64 | 256 | 64 | 62.383246 |
| \(\mathbb Z_5\) | 5 | 5 | 25 | 125 | 625 | 125 | 72.424706 |
| \(\mathbb Z_6\) | 6 | 6 | 36 | 216 | 1296 | 216 | 80.629176 |
| \(S_3\) | 6 | 3 | 18 | 48 | 126 | 21 | 45.667837 |
| \(D_4\) | 8 | 5 | 40 | 176 | 736 | 92 | 67.826829 |
| \(Q_8\) | 8 | 5 | 40 | 176 | 736 | 92 | 67.826829 |
| \(D_5\) | 10 | 4 | 40 | 160 | 700 | 70 | 63.727429 |
| \(A_4\) | 12 | 4 | 48 | 168 | 576 | 48 | 58.068015 |
| \(D_6\cong\mathrm{Dic}_3\cong C_2\times S_3\) | 12 | 6 | 72 | 384 | 2016 | 168 | 76.859460 |
| \(S_4\) | 24 | 5 | 120 | 504 | 2016 | 84 | 66.462252 |
| \(2T\subset SU(2)\) | 24 | 7 | 168 | 1008 | 5856 | 244 | 82.457523 |

Notes:
- Every entry satisfies \(D>2/137\) by a factor \(>2136\); the flat constrained pure-link model therefore fails \(E\) while satisfying \((H2)\) with \((C_A,C_B,\Gamma)=(1,1,1)\) and \(BP_{\rm loc}(n_k,1)\) (for abelian groups by the holonomy-label proof; nonabelian \(BP_{\rm loc}\) remains a `PROOF SKETCH WITH GAPS` as recorded in parallel report reports; the present report makes no new nonabelian \(BP_{\rm loc}\) claim).
- Independent audit of parallel report/338 entries: \(\mathbb Z_2,\mathbb Z_3,\mathbb Z_4,S_3,D_4,Q_8,A_4,S_4,2T\) all agree to the quoted six decimals; \(2T\)'s quoted value \(5856\) (`QUOTE` in report) is here upgraded to an independent brute-force + centralizer-formula check. New entries \(D_5,D_6,\mathrm{Dic}_3,C_2\times S_3\) extend the table; \(D_6,\mathrm{Dic}_3,C_2\times S_3\) share order 12, \(c_2=72,c_3=384,c_4=2016\) as expected from isomorphism.
- Minimum tested ratio \(c_4/|G|\) is \(8\) at \(\mathbb Z_2\); minimum tested nonabelian ratio is \(21\) at \(S_3\). Whether \(\mathbb Z_2\) minimizes \(c_4(G)/|G|\) over all finite groups is `OPEN`/`NUMERICAL` here and is not needed for any separator conclusion (the proved universal bound already gives \(D\ge6.08\)).

---

## 4. Independent audit of parallel Opening-38 algebra

All checks are in `checks.py` §D.

1. **Gram scalar family and \(R_n\).** For the exact \(2\times2\) block family \(T=\begin{pmatrix}1&C\\C&d\end{pmatrix}\), \(C^2=\kappa d\), \(T_A=e_2e_2^T\), \(B_c=\mathrm{diag}(B_c,0)\), direct computation gives \(\alpha=1/[d(1-\kappa)]\), \(\beta_0=B_c\), \(\beta=B_c/(1-\kappa)=\beta_0/(1-\kappa)\), \(\delta^2=\alpha\beta\kappa\), and Gram equality gives
   \[
   C_B^{\min}=\beta+\frac{\delta^2}{m}
   =\frac{\beta_0}{1-\kappa}\Bigl(1+\frac{\alpha\kappa}{m}\Bigr),
   \qquad
   R_n-\!C_B^{\min}=\frac{\beta_0\alpha\kappa^2}{m(1-\kappa)^2}>0.
   \]
   Exact `Fraction` identities verified at \((C_A^0,m,K_0,K_1,n)=(2,1,1,1,8),(3,3/2,2,5,10),(5/2,1/4,1,3,16)\). Expanding at \(\kappa=K_1/n\), \(\beta_0=1+K_0/n\) gives \(C_B^{\min}=1+(K_0+K_1+a_+K_1/m)/n+O(n^{-2})\), and \(R_n\) has the same leading coefficient; computed \(n(C_B^{\min}-1)\to K_{\rm lead}\) at \(n=10^2,10^3,10^4\) (`2.0003` vs \(K_{\rm lead}=2\); `3.0005` vs \(3\)). Thus the parallel sharpened leading constant \(K_{\rm lead}\) and improved margin-scale threshold are confirmed, with the refined observation that \(R_n\) itself is not attained by the scalar family (the attained minimum is \(C_B^{\min}\), differing only at \(O(n^{-2})\)). The old bound \(K=K_0+2K_1+4C_A^0K_1/m\) is strictly larger (e.g. \(10\) vs \(2\) at \(K_0=0,K_1=1,C_A^0=2,m=1\)).
2. **Trace constants.** `checks.py` §D recomputes \(\eta_*=e^{1/2055}-1=4.867364226148\times10^{-4}\) (residual \(<10^{-70}\) in \(30\log(1+\eta_*)=2/137\)), the four per-torus roots \(t_i=f^{-1}(2/(137w_i))=(9.1324251713\times10^{-4},1.8281576419\times10^{-3},3.6630364893\times10^{-3},7.3532071964\times10^{-3})\), and \(x_{\rm unif}(1)=4.868549941855\times10^{-4}\) solving \(15f(x)=2/137\). All agree with the parallel report/338 tables and FVC constants.
3. **No load-bearing error found** in the audit targets. The refined \(R_n\) and the exact \(C_B^{\min}\) both give the same sharp leading coefficient; no correction to the parallel conclusions is required.

---

## 5. Reproducibility

From `[redacted]/yang-mills/the working archive`:
```sh
python3 checks.py > checks.log 2>&1
```
Pure Python 3 stdlib (`decimal`, `fractions`, `itertools`, `math`, `random` with fixed seed); no network, no third-party imports. `checks.log` records **209 PASS / 0 FAIL**, exit code 0.

Checks cover:
- **§A aggregate trace:** \(T_*,U_*,\eta_*\) roots; exact KKT phases and transitions \(T=0.0002,\dots,25\); exact maximizer vs 400 random simplex allocations at five \(T\); sharpness near \(T_*\) with degenerate witnesses \(M=10^2,10^4,10^6\); weighted Jensen inequality checks; \(T_*<1\), \(4\eta_*/T_*=2.132879\).
- **§B split/twist:** \(M=\infty\) reductions to FVC; strict monotonicity grids for \(G\) and \(H\); uniform split roots for \(M=1,2,4,7,8,16,64,1000,\infty\) and asymmetric \(M_f=7\) roots; exact \(\delta_{\rm all}\) and \(r_{\rm all}\) identities; twist frontier for \(Z=0,\eta_*/2\) and five \((M_0,M_f)\) options; exact boundary at \(Z=\eta_*\).
- **§C finite groups:** group axioms/order sanity for 17 group entries; brute-force \(c_2,c_3,c_4\) and independent centralizer-class formula agreement; exact \(c_2=|G|k(G)\); expected quoted-value checks; \(D>2/137\); universal \(c_4\ge2|G|-1\); full table.
- **§D audit:** exact `Fraction` scalar-block Gram identities and \(O(n^{-2})\) difference; leading-coefficient convergence; trace constants.

---

## 6. Scope, limitations, and open items

1. **Actual 4D SU(2) Wilson remains `OPEN`.** Theorem 1.1 and the envelopes (0.1)-(0.2) are exact statements about arbitrary finite positive transfer spectra and the FVC quantities; they do not prove any uniform-in-\(N\) Wilson trace, gap, multiplicity or twist bound along Smith's tuning. The repaired `FT-W`/split/twist bridges remain conditional on those open dynamical inputs. No Clay/mass-gap claim.
2. **No Wilson counterexample.** The finite-group flat-constraint models of §3 are constrained pure-link measures with singular coarse-flat constraints, not finite-\(\beta\) Wilson Gibbs measures; they do not refute \((H1)+(H2)+BP_{\rm loc}\Rightarrow E\) (which remains `OPEN`; their \((H1)\) fails).
3. **Multiplicity thresholds are small-gain refinements.** The finite multiplicity \(M\) changes the single-time trace thresholds only at \(O(x^2)\), as expected; its major role is the gap-time product \(\Delta S\ge\log(M/x_M)\). The twist and split frontiers are exact implicit characterizations; the tabulated values are high-precision roots of proved monotone equations, not interval-certified rational enclosures (residuals checked below \(10^{-55}\)).
4. **Finite-group minimum conjecture.** The global minimality of \(c_4(G)/|G|=8\) at \(\mathbb Z_2\) is not proved here; only the tested-range numerical observation and the universal proved lower bound \(c_4\ge2|G|-1\) are claimed.
5. **Nonabelian \(BP_{\rm loc}\).** The present work adds no proof of the nonabelian \(BP_{\rm loc}\) step; it remains a `PROOF SKETCH WITH GAPS` from parallel report reports. Abelian \(BP_{\rm loc}\) and all \((H2)\) exact-constant claims are quoted/class-level as in those reports.

---

## 7. Credits and external scope

This report was produced inside the report swarm; external material was used only through the verified report survey and documented credits, with no external theorem supplying a missing bridge estimate:
- **an external public claim October Yang-Mills Lean package**, `yang-mills-group/YM` commit `319ecd5274241200b27bb5b143a59133fd670ea6` (Apache-2.0): Wightman QFT from 4D Wilson lattice, explicitly no unique infinite-volume limit and no mass gap; no input to `E`, FVC, `(H1)`, `(H2)`, `SC-W` or `FT-W`.
- **Alpöge-Sussman**, `ethanwsussman/Yang--Mills-LLM-experiment` (no licence file; **cite only, do not copy**): SU(2), subsequential, one observable, existence only, no gap.
- **Shoal**, `shoal/yang-mills-mass-gap` <https://shoal.club/shoal/yang-mills-mass-gap>, issues #8 (V-2) and #11 (V-5): verification/rerun protocols; no gap proof.
- **KITP Yang-Mills Working Group statements 3 (Nov 9, 2026) and 4 (Nov 25, 2026)**: statement-fidelity validation, not endorsement.
- **External method/calibration only:** A. Francescato, Hexagon `2612.00919v3`, `2612.03348v2` (CC-BY-4.0; 3D SU(2), not 4D); J. Piazza and H. Shen arXiv:2610.35286 (2D SU(N) LSI all couplings); T. Grover arXiv:2611.07400 and an external public claim Haldane gap (purity bootstrap templates); M. Goldstein and A. Guevara `marikgoldstein/qed3-mass-gap` (Apache-2.0; 3D abelian Higgs, not pure YM); S. Armstrong `scottnarmstrong/yang-mills-informalization` and `balaban-lean` (Apache-2.0); M. Hairer et al. `hairer/humanise-yang-mills` (CC-BY-4.0); A. R. Cohen, "One phase or many?"; rStation <https://rstation.ai/problems/yang_mills/papers> (AI-generated, unrefereed, no explicit licence; cite only); `arhancanli/yang-mills-mass-gap` (no licence; cite only; conditional, no gap); Yi Yu Zenodo 25530047 (no licence; cite only; fixed-\(\beta\) SU(3) plaquette bounds); da Silva Jr Zenodo 25508176 (MIT); Smith Zenodo 24094979 (CC-BY-4.0); One Cube/Hexagon `2610.00341v7` (CC-BY-4.0); T. Misumi arXiv:2612.00849; H. Shen arXiv:2611.39042; R. Nissim arXiv:2510.22788; bharathsrivats `fisher-lorentz-formalization` (Apache-2.0); ColinBundschu/mass-gap (Apache-2.0); AIdevsmartdata/yang-mills-lean-statement (Apache-2.0).
- None of these external items closes or directly bounds `E`, `(H1)`, `(H2)` or `(P)`; full-claim flood and mirrors are not corroboration (report §7).
- Internal overlap: this reserve slot independently re-derived and audited the algebraic results of the parallel Opening-38 report reports; only our own files under `the working archive` were written.

---

## 8. Public submission

Prepared for the private integrator inbox via `the release process/submit_public.py --wave report --slot report`; `the public repository` was never edited directly (permanent integrator `ses_d61cdc912ffefxY4f4L6SYnedJ` owns review, commit and push).

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
