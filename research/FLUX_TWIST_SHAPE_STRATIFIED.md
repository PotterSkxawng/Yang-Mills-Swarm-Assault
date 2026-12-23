# report - Shape-stratified flux/twist sector dictionary, exact LP thresholds, anisotropy counterexamples, and time-depth root audit (C04 X1)

**Role:** Adversarial/Red-Team 1 (X1), Campaign C04 (flux/twist sector thermodynamics and twisted-ratio constraints).

**Labels:** `PROVED` = complete finite-lattice/finite-algebra/positive-kernel-class theorem; `PROVED-CONDITIONAL` = conditional on stated continuum input; `COUNTEREXAMPLE` = explicit counterexample in the stated positive-kernel class (never actual 4D Wilson); `NUMERICAL` = decimal evaluations; `OPEN` = actual 4D SU(2) Wilson. No actual-Wilson theorem or counterexample is claimed.

---

## 0. Verdict

Actual 4D SU(2) Wilson principal-box sector data, \((P_{\rm sec})\), \((B^\circ)/(B_{\rm tun})\) and \(E\) remain **OPEN**. The inherited finite-\(N\) flux/twist algebra (report, report, report/041/042) survives all red-team tests in its stated cubic/uniform class, with three corrections: two explicit errata in report, and a sharp scope theorem showing exactly which cubic constants fail on non-cubic boxes. New deliverables:

1. **`PROVED` shape-stratified exact dictionary and LP theorem.** On a rectangular spatial 3-torus with side-length symmetry \(S_3\) (cubic), \(S_2\) (tetragonal: two equal sides), or trivial (orthorhombic), the full exact flux-twist dictionary and sharp partial-twist LP thresholds are derived, certified by exact rational primal/dual certificates, and realised by strictly positive symmetry-invariant kernels. The cubic table \(K_{\{1\}}=\frac32, K_{\{1,2\}}=K_{\{1,3\}}=1, K_{\{2,3\}}=\frac54, K_{\rm all}=\frac78\) is recovered as a special case; the tetragonal/orthorhombic tables are new.
2. **`PROVED`/`COUNTEREXAMPLE` anisotropy failures.** On a tetragonal box (e.g. Smith's mixed-aspect tori \(T_1,T_2\)):
   - no single twist class bounds flux: every one of the five classes has a blind flux orbit, with explicit strictly positive kernel having \(r_{\rm class}=1\), \(X=2.4412572566\times10^{-4}>c\);
   - the cubic inequality \(p_{\rm flux}\le\frac32 d_1\) and the equivalence \(r_1=1\Leftrightarrow\varphi=0\) fail (explicit kernel with \(p_{\rm flux}=P>0\), \(d_{T_1}=0\), \(r_{T_1}=1\));
   - the cubic orbit-trace bound \(a\le(\delta-z)/3\) fails: pure size-2 orbit gives \(a=\delta/2>\delta/3\), and its sharp free-energy gap is \(L+\log2\), not \(L+\log3\);
   - all five tetragonal twist classes have only the universal necessary bound \(r_i\ge r_{\min}\); the cubic stronger bound \(r_2\ge r_c\) is cubic-only.
3. **`PROVED` shape-uniform flux-vacuum dominance and sharp orbit gap factors.** Strict per-sector dominance \(p_0>p_{N,e}\) (conditional on strict twist positivity \(r_k>0\) as quoted from Smith Lemma 4.39) survives every shape; under \(X\le c\), the sharp free-energy factor is \(s\) for a symmetry orbit of size \(s\): cubic \((3,3,1)\), tetragonal \((2,1,1,2,1)\), orthorhombic \((1,\ldots,1)\).
4. **`PROVED`/`NUMERICAL` time-depth root-positivity audit.** Among the sharp total-\(p\) cubic LP vertices in the 8-dimensional symmetric convolution family, only the all-seven vertex \(K_7\) (and pure \(B,C\) orbit maximisers) has strictly positive \(T\)-th roots for every \(T\ge1\). The partial-twist sharp vertices fail at explicit depths: \(T=10\) for \(\{T_1\}\), \(T=8\) for \(\{T_1,T_2\}\), \(T=16\) for \(\{T_1,T_3\}\), \(T=15\) for \(\{T_2,T_3\}\). Thus partial-twist thresholds are sharp at fixed time \(s\) in the positive-spectral class, but not sharp among all-\(T\) strictly positive convolution semigroups.
5. **Errata / quantifier audit.** report eq. (0.1) has a false final equality; report's \(Z_4\) excess \(r_2-r_{\min}=7.45\times10^{-12}\) is a decimal slip for \(7.45\times10^{-9}\) (inconsistent with its own table); report's one-twist/factor-3 statements require cubic scope; the strict twisting positivity lemma is quoted for time depth \(n\ge3\); reduced-model "sector ordering flips" under anisotropy concern oscillation thresholds \(\tau_e\), not finite-\(N\) probabilities \(p_e\).

---

## 1. Setup, symmetry orbits and exact dictionary

Use \(K=\mathbb Z_2^3=\{0,\ldots,7\}\) with bit0 \(=x\), bit1 \(=y\), bit2 \(=z\); \(e\cdot k=\sum e_jk_j\bmod2\); \(\chi_e(k)=(-1)^{e\cdot k}\). Let \(Z_e=\operatorname{Tr}(\Pi_e R^{T})\), \(Z=\sum_eZ_e\), \(p_e=Z_e/Z\), \(z=Z_0-1\), \(\varphi=\sum_{e\ne0}Z_e\), \(q=\varphi/(1+z)\), \(r_k=\sum_e\chi_e(k)p_e\), \(d_k=1-r_k\), \(X=\log Z=\log(1+z)+\log(1+q)\). Exact finite-\(N\) identities (`PROVED`; earlier working reports):
\[
p_e=\frac18\sum_k\chi_e(k)r_k,\quad d_k=2\sum_{e:\,k\cdot e=1}p_e,\quad
\sum_{k\ne0}d_k=8(1-p_0),\quad X\le c\iff z+\varphi\le\delta\iff p_{\rm flux}\le\frac{\delta-z}{1+\delta},
\]
with \(p_{\rm flux}=1-p_0=\sum_{e\ne0}p_e\), \(c=1/8192\), \(\delta=e^c-1=1.220777633837710765\ldots\times10^{-4}\), \(L=\log(1/\delta)=9.010852311502157306\ldots\).

A rectangular spatial torus of physical side lengths \((L_1,L_2,L_3)\) is invariant under coordinate permutations preserving the multiset of side lengths. Exact coordinate-permutation groups: \(S_3\) if \(L_1=L_2=L_3\) (cubic), \(S_2\) if two sides are equal (tetragonal), trivial if all three differ (orthorhombic). (Translations, parity, time reflection and charge conjugation do not enlarge these orbits on \(e\) or \(k\).) For each twist orbit \(C_i\) and flux orbit \(F_j\) with total probability \(A_j=\sum_{e\in F_j}p_e\), define the exact rational dictionary
\[
d_{C_i}=\sum_j D_{ij}A_j,\qquad D_{ij}=\frac1{|F_j|}\sum_{e\in F_j}(1-\chi_e(k_i))\quad(k_i\in C_i).
\]
Then \(D_{ij}\) is independent of the representative \(k_i\in C_i\), and \(\sum_i|C_i|D_{ij}=8\).

**Theorem 1.1 (`PROVED` finite \(N\), any aspect; continuum `PROVED-CONDITIONAL` on \((P_{\rm sec})\)).**
- **Cubic** flux/twist orbits \(W_1=T_1=\{\text{weight }1\}\) (size 3), \(W_2=T_2=\{\text{weight }2\}\) (size 3), \(W_3=T_3=\{7\}\) (size 1):
  \[
  d_{T_1}=\tfrac23W_1+\tfrac43W_2+2W_3,\quad d_{T_2}=\tfrac43(W_1+W_2),\quad d_{T_3}=2(W_1+W_3),
  \]
  \[
  3r_{T_1}+3r_{T_2}+r_{T_3}=7-8p_{\rm flux}.
  \]
- **Tetragonal** (symmetry swapping bits 0,1; distinct side along bit 2) orbits \(E_1=\{1,2\}\) (size 2), \(E_2=\{4\}\), \(E_{12}=\{3\}\), \(E_{13}=\{5,6\}\) (size 2), \(E_{123}=\{7\}\); twist classes \(T_1=\{1,2\}\), \(T_2=\{4\}\), \(T_{12}=\{3\}\), \(T_{13}=\{5,6\}\), \(T_{123}=\{7\}\). The exact dictionary is
  \[
  \begin{aligned}
  d_{T_1}&=E_1+2E_{12}+E_{13}+2E_{123},\\
  d_{T_2}&=2E_2+2E_{13}+2E_{123},\\
  d_{T_{12}}&=2E_1+2E_{13},\\
  d_{T_{13}}&=E_1+2E_2+2E_{12}+E_{13},\\
  d_{T_{123}}&=2E_1+2E_2+2E_{123},
  \end{aligned}
  \qquad
  2r_{T_1}+r_{T_2}+r_{T_{12}}+2r_{T_{13}}+r_{T_{123}}=7-8p_{\rm flux}.
  \]
  The \(5\times5\) matrix \(D\) has rank 5 over \(\mathbb Q\) (verified exactly); \(d\) determines all orbit weights when all five classes are known.
- **Orthorhombic:** all seven \(e\ne0\) and \(k\ne0\) are singleton orbits, \(d_k=2\sum_{e:k\cdot e=1}p_e\), \(\sum_{k\ne0}r_k=7-8p_{\rm flux}\), \(7\times7\) matrix rank 7.

The weighted facet identity general is \(\sum_{|C_i|}r_{C_i}=7-8p_{\rm flux}\), equivalently \(X\le c\iff \sum_i|C_i|r_{C_i}\ge7-8(\delta-z)/(1+\delta)\), and is implied by \(z\le A\le\delta\) with the right side \(7-8(\delta-A)/(1+\delta)\). This is an exact equivalence, not a proof of \(X\le c\) (no circularity: it is used only in the sufficient direction with \(z\le A\) and twist lower bounds).

---

## 2. Sharp partial-twist LP theorem stratified by shape

For a shape and a subset \(S\) of its twist classes, define
\[
K_S:=\max\Bigl\{\sum_j A_j:\ A_j\ge0,\ d_{C_i}=\sum_j D_{ij}A_j\le1\ \ (i\in S)\Bigr\},
\]
and the dual \(\tau_S=2K_S=\min\{\sum_{i\in S}y_i:\ y_i\ge0,\ \sum_i D_{ij}y_i\ge1\ \forall j\}\). If the union of classes in \(S\) spans \(\mathbb F_2^3\), \(0<K_S<\infty\); otherwise \(K_S=\infty\) (a nonzero \(e\in S^\perp\) is invisible). Then under \(z\le A_0\le\delta\),
\[
d_{C_i}\le\varepsilon:=\frac{\delta-A_0}{K_S(1+\delta)}\quad(i\in S)
\quad\Longrightarrow\quad p_{\rm flux}\le K_S\varepsilon=\frac{\delta-A_0}{1+\delta}
\quad\Longrightarrow\quad X\le c,
\]
i.e. \(r_{C_i}\ge r_S(A_0):=1-(\delta-A_0)/[K_S(1+\delta)]\) for \(i\in S\). Sharp in the shape-symmetric strictly positive kernel class: for every \(S\) with finite \(K_S\), the rational LP primal vertex \(A^\star\) (sum \(K_S\)) scaled by \(\varepsilon\) gives probabilities \(p_e=\varepsilon A_j^\star/|F_j|\) realised by the symmetric convolution kernel with eigenvalues \(\lambda_0=1\), \(\lambda_e=\delta A_j^\star/(K_S|F_j|)\) for \(e\in F_j\), \((1+3\delta)/(8)>0.1249\) entries and \(X=c\), active twists \(1-\varepsilon\).

**Theorem 2.1 (`PROVED` exact rational vertex enumeration + dual certificates; `NUMERICAL` decimals).** `checks.py` computes all tables by exact `Fraction` vertex enumeration of both primal and dual LPs, asserting equality.

### 2.1 Cubic (reproduction check)
\(K_{\{T_1\}}=\frac32\), \(K_{\{T_1,T_2\}}=K_{\{T_1,T_3\}}=1\), \(K_{\{T_2,T_3\}}=\frac54\), \(K_{\{T_1,T_2,T_3\}}=\frac78\); \(\tau_S=2K_S\) reproduces report's \((3,2,5/2,2,7/4)\) basis/4a/4b/all. Blind: \(\{T_2\},\{T_3\}\). Orbit maxima reproduce report/041: \(S=\{T_1\}\): \(W_1\le\frac32,W_2\le\frac34,W_3\le\frac12\); \(S=\{T_1,T_2\}\) and \(S=\{T_2,T_3\}\): \(W_1\le\frac12,W_2\le\frac34,W_3\le\frac12\); \(S=\{T_1,T_3\}\): \(W_1\le\frac12,W_2\le\frac34,W_3\le\frac12\). (All are per-unit \(\varepsilon\) bounds.)

### 2.2 Tetragonal (all 31 nonempty class subsets)
20 spanning (4 with \(K=3/2\), 4 with \(K=5/4\), 11 with \(K=1\), 1 with \(K=7/8\)); 11 blind (rank \(<3\)): the five singletons \(\{T_1\},\{T_2\},\{T_{12}\},\{T_{13}\},\{T_{123}\}\), both-class subsets \(\{T_1,T_{12}\},\{T_2,T_{12}\},\{T_2,T_{123}\},\{T_{12},T_{13}\},\{T_{12},T_{123}\}\), and \(\{T_2,T_{12},T_{123}\}\). Spanning pairs and their exact thresholds at \(A_0=0\):
\[
\begin{array}{c|c|c}
S & K_S & r_S(0)\ \ (\text{decimal})\\ \hline
\{T_1,T_2\} & 3/2 & r_{1c}=0.999918624758518\\
\{T_1,T_{13}\} & 1 & r_{13}=0.999877937137777\\
\{T_1,T_{123}\} & 3/2 & r_{1c}\\
\{T_2,T_{13}\} & 3/2 & r_{1c}\\
\{T_{13},T_{123}\} & 3/2 & r_{1c}
\end{array}
\]
Three-class spanning values: \(K=5/4\) for \(\{T_1,T_2,T_{12}\}\), \(\{T_1,T_{12},T_{123}\}\), \(\{T_2,T_{12},T_{13}\}\), \(\{T_{12},T_{13},T_{123}\}\); \(K=1\) for the other six spanning triples; all four-class subsets have \(K=1\); the all-five subset has \(K=7/8\). Full primal vertices and dual multipliers are printed in `checks.log`. Key reading: the cubic "one axial twist" certificate transports to the tetragonal box **only** as the two-class axial set \(\{T_1,T_2\}\) (both \(r_{T_1}=r_{100}=r_{010}\) and \(r_{T_2}=r_{001}\) bounded), with the same threshold \(r_{1c}\); a single tetragonal twist class never suffices.

### 2.3 Orthorhombic (nine \(\mathrm{GL}(3,2)\) orbits)
\[
\begin{array}{c|c|c|c}
|S| & \text{orbit type} & K_S & r_S(0)\\ \hline
1,2 & \text{rank }<3 & \infty & \text{blind}\\
3 & \text{line (rank }2) & \infty & \text{blind}\\
3 & \text{basis} & 3/2 & r_{1c}\\
4 & \text{complement of a basis} & 5/4 & r_{23}=0.999902349710222\\
4 & \text{complement of a plane} & 1 & r_{13}\\
5 & \text{any }5\text{-set} & 1 & r_{13}\\
6 & \text{any }6\text{-set} & 1 & r_{13}\\
7 & \text{all seven} & 7/8 & r_{\rm all}=0.999860499586031
\end{array}
\]
This independently reproduces report's orbit classification and report's \(\tau_S\) table. In particular every spanning orthorhombic subset of size \(3\) has \(K=3/2\), every spanning size-4 subset is either \(K=5/4\) or \(K=1\), sizes \(5,6\) never beat \(K=1\), and only all seven reach \(7/8\).

---

## 3. Anisotropy counterexamples (`COUNTEREXAMPLE` in the symmetric positive-kernel class; not actual Wilson)

All kernels below are \(8\times8\) symmetric row-stochastic convolution kernels \(K_{xy}=k(x\oplus y)\), \(k(x)=\frac18\sum_e\lambda_e\chi_e(x)\), with \(\lambda_0=1\), symmetry-invariant eigenvalues, and entries \(\ge0.1249>0\).

1. **Single-class blindness on tetragonal boxes.** For each tetragonal twist class \(C\), choose an invisible orbit \(F\) with \(D_{CF}=0\) (table): \(T_1\to E_2\), \(T_2\to E_1\), \(T_{12}\to E_2\), \(T_{13}\to E_{123}\), \(T_{123}\to E_{12}\). Put total flux \(2\delta\) on \(F\): \(\lambda_e=2\delta/|F|\) for \(e\in F\). Then \(r_C=1\) for every twist in \(C\), entries positive (min \(0.12496948\)), and \(X=\log(1+2\delta)=2.4412572566\times10^{-4}>c=\log(1+\delta)\). Hence no single tetragonal twist class, at any threshold \(r\le1\), implies \(X\le c\).
2. **Failure of cubic inequality and cubic equivalence.** Tetragonal pure \(E_2=\{e=4\}\) kernel at \(X=c\) has \(p_{\rm flux}=P=1.2206286222\times10^{-4}>0\) but \(d_{T_1}=0\), \(r_{T_1}=1\). Thus \(p_{\rm flux}\le\frac32d_{T_1}\) and \(r_1=1\Leftrightarrow\varphi=0\) both fail on a tetragonal box.
3. **Failure of cubic orbit trace/gap factor 3.** Tetragonal pure \(E_1=\{1,2\}\) kernel at \(X=c\) has each sector trace \(Z_e=\delta/2=6.1038881692\times10^{-5}>\delta/3=4.0692587795\times10^{-5}\), and sharp free-energy gap \(\log(p_0/p_e)=L+\log2=9.703999492062<L+\log3=10.109464600170\). The factor \(3\) is a cubic phenomenon; the tetragonal maximum is \(2\).
4. **Cubic necessary bound \(r_2\ge r_c\) is cubic-only.** Under \(X\le c\), for any shape \(d_{C_i}\le(\max_j D_{ij})P\); the cubic weight-2 row has max coefficient \(4/3\) giving \(r_{T_2}\ge r_c=0.999837249517\), while every other cubic row and all tetragonal/orthorhombic rows have max coefficient \(2\), giving only \(r_{C_i}\ge r_{\min}=0.999755874276\). Each is sharp (pure orbit kernels).

---

## 4. Flux-vacuum dominance and orbit budgets across shapes

**Theorem 4.1 (`PROVED` finite algebra; actual-Wilson strictness `PROVED-CONDITIONAL` on quoted Smith Lemma 4.39 \(r_k>0\) for \(n\ge3\)).**
1. For every shape, \(p_0-p_e=\frac14\sum_{k:k\cdot e=1}r_k\). If all \(r_k>0\), \(p_0>p_e\) strictly for every \(e\ne0\): zero flux is the unique most probable single sector on every finite Wilson torus of any aspect and coupling. Anisotropy does not create flux-vacuum probability switching. ("Sector ordering flips" in the reduced finite-dimensional rotor model concern the oscillation thresholds \(\tau_e=\log(\theta_e^{\rm exc}/\delta)\), not \(p_e\); e.g. report's pancake values \(\tau_{(0,0,1)}=9.7396<\tau_0=9.8965\).)
2. Under \(X\le c\), if \(F\) is a shape-symmetry orbit of equality \(Z_e=a\) of size \(s\), then \(s a\le\varphi\le\delta-z\), so
   \[
   \frac{Z_e}{Z_0}\le\frac{\delta-z}{s(1+z)}\le\frac{\delta}{s},\qquad
   \log\frac{p_0}{p_e}=\log\frac{Z_0}{Z_e}\ge L+\log s.
   \]
   All are sharp at \(z=0\) by the pure-orbit kernel. Orbit factors: cubic \(W_1,W_2,W_3\to(3,3,1)\); tetragonal \(E_1,E_2,E_{12},E_{13},E_{123}\to(2,1,1,2,1)\); orthorhombic all \(1\). Under \(X\le c\) the universal per-sector bounds remain \(p_0\ge1/(1+\delta)\), \(p_e\le P\), \(p_0-p_e\ge r_{\min}\), \(\log(p_0/p_e)\ge L\).

For Smith's four transverse tori, \(T_0=(S,S,S)\) and \(T_3=(2S,2S,2S)\) are cubic; \(T_1=(2S,S,S)\) and \(T_2=(2S,2S,S)\) are tetragonal with orbit sizes \((2,1,1,2,1)\). The conditional 3-element lowest-orbit multiplicity is therefore valid only on \(T_0,T_3\); on \(T_1,T_2\) the symmetry-protected factor is \(2\) (not \(3\)). The universal factor \(1\) is unaffected.

---

## 5. Time-depth root-positivity audit of sharp cubic thresholds

In the cubic symmetric convolution family \(K(\alpha,\beta,\gamma)\) of report (\(8\times8\), entries \((1+3\alpha+3\beta+\gamma)\), \((1+\alpha-\beta-\gamma)\), \((1-\alpha-\beta+\gamma)\), \((1-3\alpha+3\beta-\gamma)\) over 8), a \(T\)-th positive power in the same family replaces \((\alpha,\beta,\gamma)\) by \((\alpha^{1/T},\beta^{1/T},\gamma^{1/T})\) (zeros stay zero). The sharp total-\(p\) LP vertices at \(X=c\) give:

\[
\begin{array}{c|c|c|c|c}
S & \text{vertex }(A,B,C) & (\alpha,\beta,\gamma) & \text{entries positive for} & \text{first fail }T\\ \hline
\{T_1\} & (3/2,0,0) & (\delta/3,0,0) & T\le9 & 10\\
\{T_1,T_2\} & (3/4,0,1/4) & (\delta/4,0,\delta/4) & T\le7 & 8\\
\{T_1,T_3\} & (1/2,1/2,0) & (\delta/6,\delta/6,0) & T\le15 & 16\\
\{T_2,T_3\} & (0,3/4,1/2) & (0,\delta/5,2\delta/5) & T\le14 & 15\\
\{T_1,T_2,T_3\} & (3/8,3/8,1/8) & (\delta/7,\delta/7,\delta/7) & \text{all }T\ge1\text{ (analytic)} & \text{none}
\end{array}
\]
Here \(T=1\) is the time-\(s\) kernel. Analytic all-\(T\) positivity holds for pure \(B\) (\(0<\beta<1\)), pure \(C\) (\(0<\gamma<1\)), and equal \(K_7\) (\(0<\alpha=\beta=\gamma<1\)); the mixed vertices fail because some entry becomes nonpositive (e.g. fourth entry for \(\{T_1\}\) fails once \(3(\delta/3)^{1/T}>1\), i.e. \(T\ge10\); second entry for \(\{T_1,T_3\}\) fails once \(2(\delta/6)^{1/T}>1\), i.e. \(T\ge16\)). Consequences: (i) the all-twist threshold \(r_{\rm all}\) and the pure-\(B\)/pure-\(C\) orbit-max thresholds are sharp even among all-\(T\) positive semigroups in this family; (ii) partial-twist sharpness statements are sharp only in the positive time-\(s\) spectral class, not uniformly in time depth \(T\) in the symmetric 8-dimensional family; (iii) no claim is made for actual Wilson transfer matrices (much larger Hilbert space).

---

## 6. Red-team audit ledger (errata, quantifiers, circularity)

| ID | Location | Finding | Severity / repair |
|---|---|---|---|
| E1 | report §0 eq. (0.1) | Printed \(\sum_{e\ne0}(p_0-p_e)=\sum_{k\ne0}r_k=8p_0-1=\sum_{k\ne0}(1-r_k)\) is false in the last equality: \(\sum_{k\ne0}(1-r_k)=8(1-p_0)\), not \(8p_0-1\). Correct: \(\sum_{e\ne0}(p_0-p_e)=\sum_{k\ne0}r_k=8p_0-1\), and separately \(\sum_{k\ne0}(1-r_k)=8(1-p_0)\). Body eq. (2.2) is correct. | Typo; does not affect body proofs. |
| E2 | report §0 item 3 / §3.1 \(Z_4\) | Prints \(r_2-r_{\min}=2s_*^2/(1+\delta)=7.45\times10^{-12}\); exact value is \(2s_*^2/(1+\delta)\approx\delta^2/2=7.45\times10^{-9}\), consistent with its own table \(r_2=0.999755881726\) vs \(r_{\min}=0.999755874276\). | Decimal slip (factor \(10^3\)); repair text/table. |
| E3 | earlier working reports/041/042 "one axial twist", factor 3, \(r_c\) | These are exact only under cubic \(S_3\) symmetry; on tetragonal \(T_1,T_2\) single classes are blind, orbit factors are at most 2, and only \(r_{\min}\) is necessary. | Scope theorem + explicit counterexamples (§2-§4). |
| E4 | report Theorem 2.5 / report Theorem 2.1 | Strict twist positivity \(r_k>0\) is quoted from Smith Lemma 4.39/report Prop. 1.1(b), whose cited proof covers time depth \(n=S/a\ge3\). State quantifier "for \(T_N\ge3\)" (or supply direct RP for \(n<3\)). | Quantifier repair; no counterexample. |
| E5 | earlier working reports "flux-vacuum switching" | Anisotropic free-rotor sector ordering flip is a statement about oscillation thresholds \(\tau_w\), not finite-\(N\) probabilities \(p_e\); exact Wilson flux-vacuum dominance \(p_0>p_e\) holds for every shape. | Clarification (§4). |
| E6 | earlier working reports/report sharp kernels at arbitrary time depth | Partial-twist total-\(p\) extremals lose strict positivity as \(T\)-th powers in the 8-dim family at explicit \(T_0\); only K7/pure B/C survive all \(T\). | Scope repair (§5). |
| V1 | Constants | Independent 80-digit Decimal values of \(\delta,L,r_{\min},r_c,r_{\rm all},r_{13},r_{23},r_{1c}\) match inherited values; all public inequalities check. | Verified, no discrepancy. |
| V2 | LP/certificates | Cubic table, orbit maxima, GL(3,2) orbit table, sharp kernels \(X=c\), pure-orbit gaps, blind kernels all pass exact/decimal checks; `checks.py` exit 0, `ALL CHECKS PASSED`. | Verified. |

**Circularity check.** The weighted facet identity is an exact equivalence given actual \(z,r_k\); the LP threshold implication is one-way (twist lower bounds + \(z\le A\Rightarrow X\le c\)); necessary bounds assume \(X\le c\). No result in this report supplies the missing dynamical Wilson inputs \(z_N(s)\le A\), \(r_{k,N}(s)\ge r\), \(r_k>0\) proof, or \((P_{\rm sec})\).

---

## 7. Bridge to C02/C03/C04 consumers

- **C02 (fixed-box trace):** use the cubic dictionary for isotropic principal boxes and the tetragonal dictionary on mixed-aspect boxes; orbit trace ceilings and orbit gap factors are shape-dependent (§4). Sector budgets must use the orbit sizes of the actual aspect; exporting factor 3 to \(T_1,T_2\) overstates the gap by \(\log(3/2)\).
- **C03/FVC (Smith \(D_N\) telescoping):** the four transverse tori are \(T_0,T_3\) cubic and \(T_1,T_2\) tetragonal. On \(T_1,T_2\), the twist alternative to the flux-trace certificate must bound a spanning subset of tetragonal classes (minimum two classes, e.g. \(\{T_1,T_2\}\) with threshold \(r_{1c}\), or \(\{T_1,T_{13}\}\) with \(r_{13}\), etc.); a single class is provably insufficient. On all tori, all seven twists give \(r_7(A)\), which is shape-independent because all seven classes cover the full group.
- **C04 (sector thermodynamics table):** certified exact tables by shape are: cubic \(K_S\in\{\frac32,1,\frac54,\frac78\}\), tetragonal distribution \(K_S\in\{\frac32(4),\frac54(4),1(11),\frac78(1)\}\) over 20 spanning subsets and 11 blind subsets, orthorhombic \(\mathrm{GL}(3,2)\) table in §2.3; orbit factors and necessary bounds in §2/§4.

**Exact final labels.** `PROVED`: Theorem 1.1 (shape dictionaries/facet identities), Theorem 2.1 (exact LP tables, dual certificates, sharp positive symmetric kernels; numerical decimals), Theorem 4.1 finite algebra and sharp orbit-gap factors; root-positivity classification in the 8-dim family (analytic pure/K7 cases plus exact sign tests); E1-E2 errata. `PROVED-CONDITIONAL`: continuum transfers under sector-resolved \((P_{\rm sec})\) and strict twist positivity \(r_k>0\) as quoted from Smith Lemma 4.39 for time depth \(n\ge3\). `COUNTEREXAMPLE`: all explicit kernels in §2-§5, in the stated symmetric positive-kernel/spectral classes only, not actual 4D Wilson. `OPEN`: actual 4D SU(2) principal-box \(z(s),p_e(s),r_k(s),X(s)\), \((P_{\rm sec})\), \((B^\circ)/(B_{\rm tun})\), \(E\), mass gap.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
