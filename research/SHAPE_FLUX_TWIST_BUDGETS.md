# report - Shape-resolved flux/twist sector budgets, exact cone/facet theorem, anisotropic free-rotor ordering, and exact anisotropic 3+1D Z2 transfer tables

**Campaign C04 (Flux/twist sector thermodynamics and twisted-ratio constraints), Computation/Certification 1.**
Workdir files: `REPORT.md`, `checks.py` → `checks.log` (pure Python 3 stdlib, deterministic, reads no files), `z2_aniso.py`, `z2_tables.py` → `z2_tables.log` (exact transfer matrices validated against brute-force 4D Z2).

**Labels.** `PROVED` = complete finite-\(N\)/finite-lattice/finite-algebra statement under the displayed hypotheses (never an actual 4D SU(2) Wilson theorem unless explicitly stated); `NUMERICAL` = reproducible double-precision evaluation of exact formulas/finite matrices; `PROVED-CONDITIONAL` = transfer under the named open convergence input; `COUNTEREXAMPLE` = failure in the stated model class only; `OPEN` = actual Wilson dynamics. Actual 4D SU(2) Wilson principal-box sector data, \((P_{\rm sec})\), \((B^\circ)\), \((B_{\rm tun})\), Smith \(E\), \((H1)\), \((H2)\), and the Clay problem remain **OPEN**; no breakthrough claim is made is made.

---

## 0. Verdict at a glance

1. **Shape-independent exact sector-defect cone and facet theorem (`PROVED`, finite \(N\); conditional under \((P_{\rm sec})\)).** Put \(d_k:=1-r_k\) (\(k\in\mathbb Z_2^3\setminus\{0\}\)), \(D:=\sum_{k\ne0}d_k\), and \(D_e^1:=\sum_{k:k\cdot e=1}d_k\), \(D_e^0:=\sum_{k\ne0:k\cdot e=0}d_k\). Then identically
   \[
   p_e=\frac{D_e^1-D_e^0}{8},\qquad p_{\rm flux}=\sum_{e\ne0}p_e=\frac{D}{8},\qquad p_0=1-\frac{D}{8},\qquad q=\frac{D}{8-D},
   \]
   \[
   X=\log(1+z)+\log\frac{8}{8-D},\qquad (X\le c)\iff D\le\frac{8(\delta-z)}{1+\delta}.
   \]
   The realizable defect vectors \(d\) are exactly the simplicial cone \(\{d\ge0:\ p_e(d)\ge0\ \forall e\ne0\}\), with seven extreme rays \(d=2\sum_{e:k\cdot e=1}\) (pure flux sectors). This gives a single linear sector-budget inequality for every shape, valid for finite-\(N\) SU(2) Wilson (with \(r_k>0\) quoted from reflection positivity/Smith Lemma 4.39) and conditionally in the continuum.

2. **Shape-resolved orbit dictionaries and sharp LP tables for all four Smith transverse tori (`PROVED` finite algebra; sharp in the positive-sector class).** Smith's tori \(T_0=(S,S,S)\), \(T_1=(2S,S,S)\), \(T_2=(2S,2S,S)\), \(T_3=(2S,2S,2S)\) have symmetry groups \(S_3,S_2,S_2,S_3\). For the two mixed prisms \(T_1,T_2\) the seven twists and seven flux sectors split into five orbits of sizes \((2,1,1,2,1)\); exact rational orbit matrices are certified (e.g. \(T_1\): \([0,1/8,-1/8,0,1/8]\), \([1/4,-1/8,-1/8,1/4,-1/8]\), \([-1/4,-1/8,1/8,1/4,1/8]\), \([0,1/8,1/8,0,-1/8]\), \([1/4,-1/8,1/8,-1/4,1/8]\)). All-twist uniform bound \(d_k\le\varepsilon\) has the universal sharp maximum \(p_{\rm flux}\le 7\varepsilon/8\) on every shape. All-three-axial-twist uniform bound has \(p_{\rm flux}\le 3\varepsilon/2\) on every shape.

3. **Anisotropic axial tradeoff facets (`PROVED`, sharp).** Let \(\varepsilon_L\) bound each axial twist along a long side and \(\varepsilon_S\) each axial twist along a short side. Then
   \[
   \boxed{\ T_1=(2S,S,S):\quad p_{\rm flux}\le \frac{\varepsilon_L}{2}+\varepsilon_S,\qquad
   T_2=(2S,2S,S):\quad p_{\rm flux}\le \varepsilon_L+\frac{\varepsilon_S}{2}.\ }
   \]
   For \(T_1\) the orbit budgets are \(p_O\le(\varepsilon_S/2,\varepsilon_S/2,\varepsilon_L/2,\min(\varepsilon_S/2,\varepsilon_L/4),\min(\varepsilon_S/2,\varepsilon_L/2))\); for \(T_2\) they are \((\varepsilon_S/2,\varepsilon_L/2,\min(\varepsilon_S/4,\varepsilon_L/2),\varepsilon_L/2,\min(\varepsilon_S/2,\varepsilon_L/2))\) in the orbit order printed in `checks.log`. Proofs are two-line probability inequalities (§2.3); sharpness is by explicit vertices. This repairs the report scope caveat that "one axial twist suffices" only on cubic boxes.

4. **Certified free-energy sector budgets \(Z_e/Z_0\) across shapes (`PROVED` rational vertex enumeration at \(z=0,X\le c\)).** At sharp threshold the exact maximum ratios imply sector-gap factors \(\delta/(Z_e/Z_0)|_{\max}\): cubic all-twist \((21/4,7/2,7/4)\) for flux weights \((1,2,3)\) up to \(O(\delta)\) corrections (exact weight-3 factor \((7+3\delta)/4\)); cubic axial \((3,6,3)\). On both prisms all-twist paired orbits give factor \(7/2\) and singlet orbits \(7/4\). Under axial bounds, the mixed long-short diagonal pair has factor \(6\), while the diagonal aligned with the equal-side plane gets factor \(3\): **shape anisotropy splits the weight-2 diagonal budget** (cubic had all three diagonals at factor \(6\)). Full certified numbers/vertices in `checks.log` §S2.

5. **Anisotropic free-rotor exact ordering theorem (`PROVED` model; theta values `NUMERICAL`).** For kinetic parameters \(\tau_j=T L_j^2/(2\beta V)>0\), \(\theta_3,\theta_4,\theta_2\) standard:
   \[
   Z_0=\frac{\theta_3(\tau_1)\theta_3(\tau_2)\theta_3(\tau_3)+1}{2},\quad
   Z_e=\frac{1}{16}\prod_{j=1}^3\bigl(\theta_3(\tau_j)+(-1)^{e_j}\theta_4(\tau_j)\bigr)+\frac12\delta_{e,0},
   \]
   \[
   T_k=\frac12\Bigl(\prod_{j:k_j=0}\theta_3(\tau_j)\prod_{j:k_j=1}\theta_4(\tau_j)+1\Bigr),\qquad r_k=\frac{T_k}{Z_{\rm tot}}>0.
   \]
   Hence \(p_0>p_e\) for every \(e\ne0\) and every rectangular shape/anisotropy (zero flux strictly most probable; no zero-to-flux switching at any \(\tau>0\)). Moreover \(\rho(t):=(\theta_3(t)-\theta_4(t))/(\theta_3(t)+\theta_4(t))=\theta_2(4t)/\theta_3(4t)\in(0,1)\) is strictly decreasing in \(t\) (product/dual theta representation; grid-certified), so among nonzero sectors the dominant one is always the weight-1 axial flux along a **shortest side**; on fixed shape it is independent of temperature/coupling scale (no nonzero-sector switching along a fixed aspect ray). Smith-shape table at FVC \(T=\ell/2,\beta=1\):
   - \(T_0\) \((\tau)=(1/4,1/4,1/4)\): \(Z_{\rm tot}=22.773311987\), \(p_0=0.144249\), dominant weight-1 \(p=0.122268\);
   - \(T_1\) \((1/2,1/8,1/8)\): \(Z_{\rm tot}=31.999220060\), \(p_0=0.140442\), dominant short-axis weight-1 \(p=0.1248167\);
   - \(T_2\) \((1/4,1/4,1/16)\): \(Z_{\rm tot}=45.046623975\), \(p_0=0.134738\), dominant short-axis weight-1 \(p=0.1236381\);
   - \(T_3\) \((1,1,1)\): \(Z_{\rm tot}=3.285028123\), \(p_0=0.321758\), dominant weight-1 \(p=0.1203818\).
   Twisted ratios are \(0.02196\text{--}0.1563\), orders of magnitude below \(r_{\min}=0.999755874276\), confirming the reduced free rotor cannot satisfy \((B^\circ)\) (consistent with report).

6. **Exact anisotropic 3+1D Z2 transfer matrices across shapes (`NUMERICAL` finite matrices validated to \(10^{-8}\) against brute-force 4D).** The anisotropic transfer matrix \(T=D^{1/2}K_tD^{1/2}\) with spatial half-plaquette weights by orientation and temporal coupling \(\beta_t\) matches brute-force 4D anisotropic Z2 partition functions on \(2\times1\times1\times1\) and \(2\times1\times1\times2\) to \(5.7\times10^{-14}\) and \(7.6\times10^{-9}\). Tables in `z2_tables.log` cover shapes \(2\times1\times1\), \(3\times1\times1\), \(2\times2\times1\), temperature \(n=1,2,4,8,16,32\), anisotropy \(\lambda=\beta_t/\beta_s\in\{0.25,0.5,1,2,4\}\), and bare coupling scans. All 8 flux sectors obey the exact Walsh/Fourier identities; \(p_0\) is the unique most probable sector and every \(r_k>0\) on the entire computed grid (zero rows with \(p_e>p_0\) or \(r_k<0\)). The \(2\times2\times1,\beta=0.5,n=16\) row reproduces report's \(r_{001}=0.339602\). This is a finite Z2 gauge toy, not 4D SU(2) Wilson.

---

## 1. Exact missing-sector algebra and cone proof

Let \(K=\{0,1\}^3\), \(\chi_e(k)=(-1)^{e\cdot k}\). For any realizable positive centre-graded spectral data \(p_e\ge0,\sum p_e=1\), \(r_k=\sum_e\chi_e(k)p_e\), \(d_k=1-r_k\) (\(k\ne0\)):
\[
d_k=2\sum_{e\ne0:\,k\cdot e=1}p_e,\qquad
p_e=\frac18\sum_{k\in K}\chi_e(k)(1-d_k)\quad(e\ne0)
=\frac18\Bigl(\sum_{k:\,k\cdot e=1}d_k-\sum_{k\ne0:\,k\cdot e=0}d_k\Bigr).
\]
The sum \(\sum_{k\ne0,k\cdot e=0}d_k=D_e^0\) cannot be dropped: omitting it gives a false inverse identity. Summing \(p_e\) over \(e\ne0\) gives \(D_e^1\) count 4 and \(D_e^0\) count 3 per \(k\), hence \(p_{\rm flux}=D/8\) and \(p_0=1-D/8\). Since \(Z=1+z+\phi\), \(p_{\rm flux}=\phi/Z\), \(p_0=(1+z)/Z\), one has \(q=\phi/(1+z)=D/(8-D)\) and \(X=\log Z=\log(1+z)+\log(8/(8-D))\). The map \(p\mapsto d\) is invertible on the 7-dimensional subspace; its image of the probability simplex is the cone \(\{d\ge0,\ p_e(d)\ge0\ \forall e\ne0\}\) (seven facets plus the automatic \(d_k\ge0\)), with seven extreme rays \(d_k=2\mathbf 1_{k\cdot e=1}\) (one per pure sector \(p_e=1\)). This is verified exactly with `Fraction` arithmetic on random spectra in `checks.log` §S0.

For actual finite-\(N\) SU(2) Wilson, \(p_e\ge0\) always, and \(r_k>0\) by reflection positivity/Smith Lemma 4.39, so \(d_k<1\); all statements below are unconditional finite-\(N\) algebra. Continuum versions are `PROVED-CONDITIONAL` on \((P_{\rm sec})\).

---

## 2. Shape-resolved LP theorem and certified tables

### 2.1 Orbit dictionaries (`PROVED`)

Coordinate permutations in the residual symmetry group (spatial coordinate permutations only; the Euclidean time direction is distinct) map twists and flux sectors by the same permutation, and commute with the finite-\(N\) Wilson transfer operator. Thus \(d_k\) and \(p_e\) are constant on group orbits, and the exact orbit map \(p_O=\sum_t M_{O,t}d_t\) is obtained by averaging the exact \(7\times7\) matrix above. Certified orbit sizes:
- \(S_3\) (cubic \(T_0,T_3\)): sizes \((3,3,1)\), twist/flux orbits = Hamming weights \((1,2,3)\).
- \(T_1=(2S,S,S)\) and \(T_2=(2S,2S,S)\): five orbits sizes \((2,1,1,2,1)\) and \((1,2,2,1,1)\), with explicit representatives and matrices in `checks.log` §S1. In \(T_1\), the long axis is coordinate \(0\), fixed by swap \(1\leftrightarrow2\); orbits are: pair short-axial \(\{(010),(001)\}\), short diagonal \(\{(011)\}\), long axial \(\{(100)\}\), mixed pair \(\{(101),(110)\}\), all-ones \(\{(111)\}\). In \(T_2\), swap \(0\leftrightarrow1\) fixes the short axis \(2\); orbits are: short axial \(\{(001)\}\), long axial pair \(\{(010),(100)\}\), mixed pair \(\{(011),(101)\}\), long diagonal \(\{(110)\}\), all-ones \(\{(111)\}\).
- Generic rectangular shape: trivial symmetry, all seven independent.

### 2.2 Exact linear sector budgets

For any finite \(N\) (or under \((P_{\rm sec})\)), shape-independent:
\[
\boxed{\ D=\sum_{k\ne0}(1-r_k)\le \frac{8(\delta-z)}{1+\delta}\ },\qquad
z\le A\implies \sum_{k\ne0}(1-r_k)\le\frac{8(\delta-A)}{1+\delta}.
\]
Under a uniform twist bound \(d_k\le\varepsilon\) on a twist subset \(S\), the sharp homogeneous LP \(\max p_{\rm flux}=K_{S,p}\varepsilon\) has \(K_{S,p}=\tau_S/2\), where \(\tau_S\) is the exact covering number of report. `checks.py` re-derives all six spanning generic \(GL(3,2)\)-orbit values by exact rational simplex: \(\tau_S/2=(3/2,1,5/4,1,1,7/8)\) for basis, plane-complement, basis-complement, five, six, all seven; a rank-2 line subset is blind (unbounded). Sufficient threshold with \(z\le A\):
\[
r_k\ge 1-\frac{2(\delta-A)}{(1+\delta)\tau_S}\quad(k\in S)
\quad\Longrightarrow\quad X\le c.
\]
Cubic \(S_3\) reproduces report/041 exactly: \(K_S=(3/2,1,1,5/4,7/8)\) for subsets \(\{1\},\{1,2\},\{1,3\},\{2,3\},\{1,2,3\}\), and per-sector maxima for \(S=\{1\}\) are \((1/2,1/4,1/2)\) (orbit totals \((3/2,3/4,1/2)\)).

### 2.3 Anisotropic axial facets (`PROVED`; sharp)

For \(T_1\), write flux per sector as \(b=p_{100}\), \(a=p_{010}=p_{001}\), \(c=p_{110}=p_{101}\), \(d=p_{011}\), \(f=p_{111}\). Then \(d_{100}=2(b+2c+f)\le\varepsilon_L\) and \(d_{010}=d_{001}=2(a+c+d+f)\le\varepsilon_S\). Hence \(b+2c+f\le\varepsilon_L/2\) and \(a+c+d+f\le\varepsilon_S/2\). Therefore
\[
p_{\rm flux}=b+2a+2c+d+f=(b+2c+f)+(2a+d)\le\frac{\varepsilon_L}{2}+2(a+c+d+f)\le\frac{\varepsilon_L}{2}+\varepsilon_S.
\]
Equality is attained by \(b=\varepsilon_L/2,\ a=\varepsilon_S/2,\ c=d=f=0\) (for small \(\varepsilon\)). The same two constraints give the sharp per-orbit formulas quoted in §0: e.g. \(p_{011}=d\le\min(\varepsilon_S/2-\dots,\varepsilon_L/4)\) and \(p_{111}=f\le\min(\varepsilon_S/2,\varepsilon_L/2)\); exact LP verification on rational pairs \((\varepsilon_L,\varepsilon_S)\) is in `checks.log` §S1.

For \(T_2\), write \(a=p_{001}\), \(b=p_{100}=p_{010}\), \(c=p_{110}\), \(d=p_{011}=p_{101}\), \(f=p_{111}\). Then \(d_{001}=2(a+2d+f)\le\varepsilon_S\), \(d_{100}=d_{010}=2(b+c+d+f)\le\varepsilon_L\). Hence \(b+c+d+f\le\varepsilon_L/2\) and \(a+2d+f\le\varepsilon_S/2\). Therefore
\[
p_{\rm flux}=a+2b+c+2d+f=2(b+c+d+f)+(a-c)\le\varepsilon_L+a\le\varepsilon_L+\frac{\varepsilon_S}{2}.
\]
Equality at \(b=\varepsilon_L/2,\ a=\varepsilon_S/2,\ c=d=f=0\). Note that uniform \(\varepsilon_L=\varepsilon_S=\varepsilon\) gives \(3\varepsilon/2\) for both prisms, coinciding with the cubic axial bound; shape anisotropy matters only when the two direction budgets differ. The exact per-orbit formulas of §0 are verified at five rational pairs (including degenerate \(\varepsilon_L=0\) and \(\varepsilon_S=0\)) in `checks.log`.

### 2.4 Certified free-energy / gap budgets (`PROVED` rational vertex enumeration)

Since \(Z_e/Z_0=p_e/p_0=p_e/(1-D/8)\), at \(z=0\) and \(X\le c\) the sharp maximum of \(Z_e/Z_0\) over the polytope \(\{d\ge0: p_O(d)\ge0,\ d_t\le\varepsilon_t,\ D\le D_{\max}:=8\delta/(1+\delta)\}\) is attained at a vertex; `checks.py` enumerates all exact `Fraction` vertices for cubic and both prism shapes and prints every value. Selected certified maxima (full precision in `checks.log`):
- Cubic all-twist threshold (\(d_t\le D_{\max}/7\)): flux weights \((1,2,3)\) have \(\max Z_e/Z_0=(2.325250179499,3.487875269249,6.975507241506)\times10^{-5}\), i.e. gap factors \(\delta/\max=(21/4+O(\delta),7/2+O(\delta),7/4+O(\delta))\); the weight-3 exact factor is \((7+3\delta)/4\).
- Cubic axial threshold (\(d_1\le D_{\max}/12\)): weights \((1,2,3)\) give max ratios \((4.069258779459,2.034505205807,4.068927629069)\times10^{-5}\), factors \((3.000000,6.000366,3.000244)\).
- \(T_1\) all-twist: paired orbits \(3.487875269249\times10^{-5}\) (factor \(3.500061\)), singlet orbits \(6.975507241506\times10^{-5}\) (factor \(1.750092\)). \(T_1\) axial: short-axial pair and long-axial singlet \(4.069258779459\times10^{-5}\) (factor \(3.000000\)), short diagonal \(4.069093197527\times10^{-5}\) (factor \(3.000122\)), mixed pair \(2.034546598763\times10^{-5}\) (factor \(6.000244\)), all-ones \(4.068927629069\times10^{-5}\) (factor \(3.000244\)).
- \(T_2\) all-twist: short-axial singleton, long diagonal and all-ones have factor \(1.750092\), long-axial pair and mixed pair factor \(3.500061\). \(T_2\) axial: short-axial and long-axial have factor \(3.000000\), long diagonal \(3.000122\), mixed pair \(6.000244\), all-ones \(3.000244\).
Thus every sector gap \(F_e=-\log(Z_e/Z_0)\) obeys the certified bound \(F_e\ge L+\log(\text{factor})+O(\delta)\) (with exact vertex expression for each sector). Shape anisotropy sharpens the pure-equal-plane diagonal to factor \(3\) while mixed long-short diagonals remain at factor \(6\).

---

## 3. Anisotropic free-rotor theorem and Smith-shape table

The anisotropic constant-mode kinetic Hamiltonian is \(\widehat H=-\sum_j\tau_j\partial_{\alpha_j}^2\), \(\tau_j=T L_j^2/(2\beta V)\); Weyl inversion adds \(1\) to twisted traces. Fourier inversion gives the closed forms in §0. Since \(\theta_3(\tau),\theta_4(\tau)>0\) for all \(\tau>0\), all \(T_k>0\) and all \(Z_e>0\) (for \(e\ne0\) each factor \(\theta_3\pm\theta_4>0\)), while \(Z_0\) contains an extra \(+\frac12\) and the largest product; hence \(Z_0>Z_e\) strictly for every nonzero \(e\) and every anisotropy, at every \(\tau>0\) - the zero-flux sector never loses dominance in this model. For nonzero sectors, \(Z_e/Z_f=\prod_j u_j(e_j)/u_j(f_j)\) with \(u_j(0)=\theta_3+\theta_4\), \(u_j(1)=\theta_3-\theta_4\), so the ordering is controlled by \(\rho(\tau_j)\in(0,1)\). Since \(\rho(t)=\theta_2(4t)/\theta_3(4t)\) decreases from \(1\) to \(0\), the largest \(\rho\) is on the smallest \(\tau_j\), i.e. the shortest spatial side; a weight-1 flux sector along that side strictly dominates every higher-weight sector (products of numbers in \((0,1)\) are smaller than each factor). At fixed shape this ordering is independent of overall \(\tau\) scale, so there is no flux-vacuum switching along an aspect ray; switching between which axial direction is dominant occurs only when the aspect ordering changes.

Smith-shape numerical evaluation (`checks.log` §S3) uses the exact theta product formulas and verifies the exact Walsh identities, positivity, strict \(Z_0\) dominance, and shortest-axis dominance for all four shapes at the FVC point. Values are in §0; dominant weight-1 probabilities are \(0.122268,0.1248167,0.1236381,0.1203818\) and minimum twisted ratios \(0.0219555,0.0156254,0.0110996,0.1563410\) for \(T_0,T_1,T_2,T_3\), all far below \(r_{\min}\). This is a reduced-model statement; actual Wilson values remain **OPEN**.

---

## 4. Exact anisotropic 3+1D Z2 transfer matrix cross-check

`z2_aniso.py` builds the gauge-fixed spatial gauge-orbit transfer matrix on rectangular spatial tori, with orientation-resolved spatial plaquette couplings \((\beta_{xy},\beta_{xz},\beta_{yz})\) and temporal coupling \(\beta_t\), and validates it against direct brute-force enumeration of the anisotropic 4D Z2 partition function. Validation (`z2_tables.log`): for \(2\times1\times1\) spatial, \((\beta_{xy},\beta_{xz},\beta_{yz},\beta_t)=(0.7,0.4,0.9,0.6)\), \(\operatorname{Tr}T=347.3483537426\) vs brute \(347.3483537426\) (diff \(-5.68\times10^{-14}\)); \(\operatorname{Tr}T^2=14054.00670070\) vs brute \(14054.00670069\) (diff \(7.59\times10^{-9}\)). Isotropic row \(2\times1\times1\times1\) also matches to \(2.5\times10^{-12}\).

Computed tables (`z2_tables.log`):
- \(2\times1\times1\), \(\beta_s=0.5\), \(n=1,2,4,8,16,32\): \(X=1.460713,0.894043,0.472564,0.135845,9.854274\times10^{-3},4.879268\times10^{-5}\); \(q=2.7659,1.4214,0.60403,0.14550,9.9030\times10^{-3},4.8794\times10^{-5}\); all twists positive, \(p_0\) largest.
- anisotropy \(\lambda=\beta_t/\beta_s=0.25,0.5,1,2,4\) at \(\beta_s=0.5,n=8,16\): \(\lambda=0.25\) gives \(X=9.87\times10^{-6}\) at \(n=8\) and \(4.87\times10^{-11}\) at \(n=16\); \(\lambda=4\) gives \(X=1.8217,1.6420\) with \(p_0=0.1618,0.1936\), \(r_{100}=0.28497,0.52713\) - deconfined but still \(p_0\) largest and all \(r_k>0\).
- \(3\times1\times1\), \(\beta_s=0.2,0.4,0.6,0.8\) at \(n=8,16\), and anisotropy \(\lambda=0.5,2\) at \(\beta_s=0.5,n=16\): all rows satisfy exact Walsh identities, \(p_0\) largest, no negative \(r_k\).
- \(2\times2\times1\), \(\beta_s=0.5,n=8,16\): \(X=0.532450,0.400775\); \(q=0.703100,0.492981\); \(p_0=0.587165,0.669801\); \(r_{001}=0.174802,0.339602\), reproducing report's \(r_{001}\approx0.3396\) at \(n=16\). Summary across the whole grid: 0 rows with negative \(r_k\), 0 rows with \(p_e>p_0\). This is a finite Z2 toy, not 4D SU(2) Wilson; it shows the exact positive-sector inequalities and flux-vacuum dominance are realized across shapes/anisotropy in a tractable gauge model.

---

## 5. Red-team audit, inherited constants, scope repairs

1. **Inherited constants re-checked with 60-digit `Decimal`:** \(\delta=e^{1/8192}-1=1.220777633837710765\ldots\times10^{-4}\), \(L=9.010852311502157306\ldots\), \(r_{\min}=0.999755874276\), \(r_c=0.999837249517\), \(r_{\rm all}=0.999860499586\), \(r_{1c}=0.999918624759\); general-\(M\) table reproduced. No discrepancy with report/041/042/046/047.
2. **Scope repair of report:** "one axial twist controls all flux" is cubic-\(S_3\) only. On \(T_1,T_2\) the residual symmetry is \(S_2\); we provide exact prisms tables and anisotropic axial facets. The uniform all-three-axial bound \(p_{\rm flux}\le 3\varepsilon/2\) survives on all shapes, but individual axial bounds must be treated by shape (and can differ by long vs short direction).
3. **Free-energy factor subtleties:** the simple leading factors \((21/4,7/2,7/4)\) are not exact at finite \(\delta\); vertex enumeration shows \(O(\delta)\) corrections (e.g. weight-3 exact \((7+3\delta)/4\)). Do not quote the rational factors as exact equalities without \(O(\delta)\) or the vertex formula.
4. **Mixed-sector diagonal factors:** cubic \(T_1,T_2\) cubic subset table \(K_S\) is reproduced; on prisms the diagonal aligned with equal sides has stronger gap factor \(3\) than the mixed long-short diagonal factor \(6\). This is a genuinely new shape-resolved budget effect.
5. **Free rotor naive inverse trap:** the identity \(p_e=(1/8)\sum_{k:k\cdot e=1}d_k\) (omitting \(-D_e^0/8\)) is false; `checks.py` verifies the correct signed formula only. Earlier free-rotor monotonicity test initially failed only from float underflow at \(t\gtrsim 30\) (\(e^{-t}<10^{-16}\)); the corrected test certifies nonincreasing with strict decrease on \(>300\) grid points and negative derivative on \(t\in[0.25,6]\).
6. **Z2 transfer matrix:** naive trace sums must use diagonal entries (matrix trace), not sum of all entries; anisotropic generalization validated against brute force to \(7.6\times10^{-9}\). Tables are finite-matrix `NUMERICAL`; no actual-Wilson implication.
7. **No actual-Wilson result/obstruction:** every actual-Wilson sector input along the principal tuning remains **OPEN**; no counterexample to actual Wilson is claimed. External Misumi/rStation conventions are not used here; no external data imported.

---

## 6. Consumer bridge (C02/C03 and sector budgets)

- **Universal exact budget:** any C02/C03 input giving neutral trace \(z\le A\) reduces \((B^\circ)\) at that box to the single linear inequality \(\sum_{k\ne0}(1-r_k)\le 8(\delta-A)/(1+\delta)\), equivalently \(1+3r_1+3r_2+r_3\ge8(1+A)/(1+\delta)\) in cubic or the orbit-weighted \(D\) inequality in any shape. This is sharper than separate coordinate thresholds and is shape-exact.
- **For C02 fixed-box computations:** use the shape-specific orbit dictionary and sharp per-orbit gap factors of §2.4 (cubic \(T_0,T_3\): factors \(21/4,7/2,7/4\) all-twist, \(3,6,3\) axial; \(T_1/T_2\): paired vs singlet orbit factors and mixed-diagonal factor \(6\) vs aligned-diagonal factor \(3\)) to set sector budgets and needed numerical precision. Do not impose cubic \(S_3\) "one-axial-twist" thresholds on mixed tori.
- **For C03 principal-box limits:** \((P_{\rm sec})\) needs convergence of \(z(s)\) and the seven \(d_k(s)\) at each Smith shape separately; the exact shape-resolved inequalities are unchanged under limits. The anisotropic axial facets give the sharp tradeoff if only direction-resolved twist bounds (long versus short cycles) are available.
- **For reduced-model comparisons:** the anisotropic free-rotor theorem (zero flux strictly dominant; shortest-side weight-1 dominates nonzero sectors; no switching along fixed aspect; raw twisted ratios \(\ll r_{\min}\)) sets the baseline that any actual-Wilson \((B^\circ)\) proof must overcome by dynamical suppression of flux/twists. The exact Z2 toy table gives a tractable finite-gauge realization of all identities and flux-vacuum dominance across shapes/anisotropy.

---

## 7. Reproducibility and files

Run in `the working archive`:
```
python3 checks.py > checks.log            # pure stdlib, deterministic, reads no files
python3 z2_tables.py > z2_tables.log      # exact Z2 transfer matrices, validated vs brute 4D
```
`checks.py` sections: S0 constants/Walsh/cone; S1 exact Fraction simplex LP shape tables/anisotropic facets/generic \(\tau_S\); S2 exact fractional-vertex free-energy ratios; S3 anisotropic theta free-rotor ordering and Smith shapes. `z2_aniso.py` builds/validates the anisotropic Z2 transfer matrix; `z2_tables.py` produces the shape/temperature/anisotropy tables. Final `checks.log`: **37 PASS / 0 FAIL, ALL CHECKS PASSED** (see file). `z2_tables.log`: all rows PASS, 0 negative \(r_k\), 0 rows \(p_e>p_0\).

**Credits.** Internal inputs quoted/reproduced: report `PRINCIPAL_FLUX`, report `TRACE_TWIST`, report (cubic LP \(K_S\)), report (3+1D Z2 transfer benchmark and 2D adjudication), report (\(\tau_S\) covering numbers), report (scope repair/caveats), report (free-rotor replication), report/017/021 (anisotropic holonomy/FVC shapes and \(\tau_j\) scaling), report/360/376 (synthesis/errata). External: none used as mathematical input; no unlicensed material copied.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
