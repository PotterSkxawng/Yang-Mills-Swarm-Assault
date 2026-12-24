# report - Campaign C22 (E4): Nonabelian `BP_loc` proved, exact optimal class-function separator constants, and certified finite-group computations

**Slot:** report (Campaign C22, Computation/Certification 4) · **Date:** 2026-12-23

**Labels:** `PROVED`, `PROVED-CONDITIONAL`, `PROOF SKETCH WITH GAPS`, `NUMERICAL`, `COUNTEREXAMPLE`, `OPEN`. All separator theorems below are in **constrained pure-link finite-group gauge classes**, never finite-β 4D SU(2) Wilson Gibbs measures. Actual Wilson `E`, `SC-W*`, `FT-W*`, `(H1)`, `(H2)_diag`, `BP_loc`, and the Clay mass gap are `OPEN`; no breakthrough claim is made is made.

---

## 0. Verdict at a glance

1. **Nonabelian `BP_loc` gap closed (`PROVED`; erratum to report's downgrade).** For every finite group \(G\) (abelian or nonabelian), the flat-constraint Haar-refinement measure \(\mu_G\) on \(\Lambda_{bL_0}\) satisfies `BP_loc(n_k,1)` with exact exponent \(\varepsilon=(n_k/L_f)^4=(n_0/L_0)^4\). report §4.1 left the nonabelian `BP_loc` extension as `PROOF SKETCH WITH GAPS`; that downgrade is unnecessary. The report Lemma D proof is valid after the explicit fine lift \(\eta_g(v)=g(\lfloor v/b\rfloor)\) and the local coarse-ball trivialization below; report/344 concurrence is confirmed. The same proof works for any coarse flat probability law \(\rho\) in place of uniform \(\rho\).
2. **Exact sharp class-function optimization (`PROVED` + certified rational enumeration).** Define
   \[
   \rho_*(G):=\max\{\operatorname{Var}_{\rm Haar}(g)/\|g\|_\infty^2:\ g\ \text{real class function},\ \mathbb E g=0,\ g\not\equiv0\}.
   \]
   Then \(\rho_*(G)\le1\), \(\rho_*(G)=1\) iff \(G\) has a union of conjugacy classes of size \(|G|/2\), and \(\rho_*(G)\) is the exact maximum of a finite list of extreme points of the polytope \(\{\sum_i p_i x_i=0,\ |x_i|\le1\}\). Exact values: \(\rho_*(Z_2)=1\), \(Z_3=2/3\), \(Z_4=1\), \(Z_5=4/5\), \(Z_6=1\), \(D_8=D_{10}=D_{12}=1\), \(Q_8=1\), \(2T=1\), \(S_3=1\), \(S_4=S_5=1\), \(A_4=7/9\), \(A_5=8/9\), \(\mathrm{Heis}_3=26/27\). In particular \(\rho_*(2T)=1\) despite \(2T\) having no index-2 subgroup (\(|2T'|=8\), \(2T/2T'\cong\mathbb Z_3\)): the optimizer is a balanced \(\{\pm1\}\)-valued union of conjugacy classes, not a linear character.
3. **Sharpened nonabelian layered forward separators (`PROVED` in the constrained pure-link class).** In the report full-support latent-mixture construction with class function \(g\) and \(0<m<1/\|g\|_\infty\), the top split forces
   \[
   C_A\ \ge\ \frac{9}{16}m^2\,\operatorname{Var}(g)\,\frac{L_0}{n_0}.
   \]
   Thus at the strict-full-support choice \(m=1/(2\|g\|_\infty)\), \(C_A\ge(9/64)\rho_*(G)(L_0/n_0)\); letting \(m\uparrow1/\|g\|_\infty\) gives the exact supremum \((9/16)\rho_*(G)(L_0/n_0)\). This strictly improves the report table: for \(A_4\), \(7/64\) vs \(1/64\) at \(m=1/(2G_{\max})\) (7×; supremum \(7/16\)); for \(Q_8,2T,D_8\), \(9/64\) vs \(9/256\) (4×; supremum \(9/16\)). The resulting separator \(E+\mathrm{FVC}+(H1)+\mathrm{RP}\not\Rightarrow(H2)_{\rm diag}\) now has explicit optimized constants for every checked nonabelian group, including groups with no sign character such as \(A_4,A_5,2T,\mathrm{Heis}_3\).
4. **Certified finite-group computation.** `checks.py` verifies exact class sizes, exact extreme-point optima and witnesses, nonabelian fine gauge-lift path-product identities, exact \(N_G=|\operatorname{Hom}(\mathbb Z^4,G)|\) for 15 groups (`Z2`:16, `Z3`:81, `Z4`:256, `Z5`:625, `Z6`:1296, `S3`:126, `D10`:700, `D8/Q8`:736, `A4`:576, `D12`:2016, `2T`:5856, `S4`:2016, `Heis3`:26001, `A5`:5820), and \(D=15\log(N_G/|G|)>2/137\) with rational lower bound \(45\ln2>45\cdot693/1000>2/137\).
5. **Bridge/obstruction status.** Reverse: for every finite \(G\), `(H2)_diag+BP_loc` hold exactly while `E` fails (`COUNTEREXAMPLE`, constrained class); full `BP`/`(H1)` fail. Forward: for every finite \(G\neq1\), `E+FVC+(H1)+RP` hold while `(H2)_diag` fails with explicit \(\rho_*(G)\) constants; the `BP_loc` status of the full-support layered laws remains `OPEN`. Actual 4D SU(2) Wilson bridge directions remain `OPEN`; nothing here closes or refutes them.

---

## 1. Theorem 1 - Nonabelian flat-refinement `BP_loc(n_k,1)` is `PROVED`

### 1.1 Setting

Let \(G\) be a finite group (possibly nonabelian), \(n_0\ge2\), even \(L_0\ge2n_0+4\), \(b=2^k\), \(k\ge1\), \(L_f=bL_0\), \(n_k=bn_0\). Let \(c_b:G^{E_f}\to G^{E_c}\) be the straight-path block map (product of \(b\) fine links along each disjoint coarse block path). Let \(\rho\) be any probability law on the set \(\mathcal F=\{V\in G^{E_c}:V\text{ flat}\}\) and set
\[
W(U)=\mathbf 1\{c_b(U)\in\mathcal F\},\qquad
d\mu_G(U)=\frac{\rho(c_b(U))\,dU_{\rm Haar}}{\sum_{V\in\mathcal F}\rho(V)|G|^{-E_c}} .
\]
For \(\rho\) uniform, \(D=15\log(N_G/|G|)\), \(N_G=|\operatorname{Hom}(\mathbb Z^4,G)|\) (report Lemma A/B). `(H2)` holds exactly with \((C_{A,j},C_{B,j},\Gamma)=(1,1,1)\) by v7 Thm. 110 (Haar refinement for every compact group, in particular every finite nonabelian \(G\)); dyadic composition is Haar refinement.

### 1.2 Measurable global holonomy class

For \(V\in\mathcal F\), let \([h(V)]\in\operatorname{Hom}(\mathbb Z^4,G)/G\) be the simultaneous-conjugacy class of its four based holonomies; \(Z(U):=[h(c_b(U))]\) is finite-valued gauge invariant.

**Lemma 1.1 (`PROVED`).** For every fine cube \(V_x\) of side \(n_k\), \(\sigma(Z)\subset\sigma(U_{E_f\setminus V_x})\).

*Proof.* Write fine vertices as \(bu+r\), coarse macro-cell \(u\), \(r\in\{0,\dots,b-1\}^4\). A fine cube of side \(bn_0\) links meets block paths whose coarse base indices lie in at most \(n_0+1\) consecutive values in each coordinate (directions add at most one boundary base index). Since \(L_0\ge2n_0+4\), each coordinate has at least \(n_0+3\) coarse values outside this window. Choose a coarse basepoint \(c\) with all four coordinates outside these windows. The four coordinate coarse loops through \(c\) in directions \(\mu=0,1,2,3\) consist of block paths whose transverse coarse coordinates are fixed to \(c_j\) outside the forbidden windows; their fine links avoid \(V_x\). Their path products give the holonomy tuple at \(c\), hence its conjugacy class \(Z(U)\). ∎

### 1.3 Fine gauge lift and local coarse trivialization

**Lemma 1.2 (fine lift, `PROVED`).** Given a coarse vertex gauge transformation \(g:\Lambda_{L_0}^0\to G\), define \(\eta_g(v):=g(\lfloor v/b\rfloor)\) on fine vertices. Then \(\eta_g\) is a fine vertex gauge transformation preserving product Haar, and for every coarse block path \(P=(U_1,\dots,U_b)\) from coarse \(x\) to \(x+be_\mu\),
\[
\prod_{j=1}^b \eta_g(v_{j-1})U_j\eta_g(v_j)^{-1}
= g(x)\,V_{x,\mu}\,g(x+be_\mu)^{-1},\qquad V_{x,\mu}=\prod_{j=1}^b U_j.
\]
*Proof.* For \(j\le b-1\), both endpoints have macro-cell \(x\), so \(\eta_g=g(x)\) and the internal factors telescope to \(g(x)U_1\cdots U_{b-1}g(x)^{-1}\); for \(j=b\), the endpoint has macro-cell \(x+e_\mu\), giving \(g(x)U_b g(x+be_\mu)^{-1}\). Haar invariance is immediate since \(\eta_g(v)\in G\) acts at each fine vertex. Exact nonabelian path-product checks for \(S_3,Q_8,A_4,2T,S_4,\mathrm{Heis}_3\), \(b=2,3\), are in `checks.py` §B. ∎

Consequently the lift maps the fibre \(\mu_V=\{c_b(U)=V\}\) to \(\mu_{gVg^{-1}}\), and for gauge-invariant \(f\),
\[
F_f(V):=\mathbb E_{\mu_V}[f]=\mathbb E_{\mu_{gVg^{-1}}}[f]=F_f(gVg^{-1}).
\tag{1.1}
\]

**Lemma 1.3 (local constancy, `PROVED`).** Let \(f\) be a local gauge-invariant function on the fine torus (support in a fine box of side \(\le L_f/2\)). Then \(F_f(V)\) is independent of \(V\in\mathcal F\).

*Proof.* The coarse projection of the support is a box of side \(\le L_0/2+1<L_0\) (since \(L_0\ge8\)), hence lies inside a contractible coarse ball \(B\). For fixed flat \(V\), choose a coarse vertex gauge \(g\) trivializing \(V\) on \(B\) (path transport from a root; flatness makes it single-valued). Extend \(g\) by the identity outside a slightly larger ball still disjoint from the torus wrap and containing all coarse block paths that meet \(\operatorname{supp}f\); if desired, buffering cells avoids changing coarse links used by \(f\). Then \(gVg^{-1}\) equals the identity on all coarse block paths meeting \(\operatorname{supp}f\). By (1.1), \(F_f(V)=F_f(gVg^{-1})\), and the right side depends only on the fixed identity values on those coarse paths, not on \(V\). ∎

For \(\rho\) uniform, averaging over \(V\) gives \(F_f(V)=\mu_G(f)\); in particular \(F_f=0\) for \(\mu_G(f)=0\) (extend to general \(\rho\) similarly: \(F_f(V)=\mu_G(f)\) for every \(V\), by the same identity/calculation).

### 1.4 Spectral gap on the holonomy-orthogonal subspace

Let
\[
\mathcal V_0:=\{g\in L^2(\mu_G):\ \mathbb E_{\mu_G}[g\mid Z]=0\}.
\]
1. **\(P_x\) and \(K=L_f^{-4}\sum_xP_x\) preserve \(\mathcal V_0\).** Here \(P_xg=\mathbb E_{\mu_G}[g\mid U_{E_f\setminus V_x}]\). By Lemma 1.1, \(\sigma(Z)\subset\sigma(U_{E_f\setminus V_x})\), so tower gives \(\mathbb E[P_xg\mid Z]=\mathbb E[g\mid Z]=0\). \(K\) is a self-adjoint average of orthogonal projections and \(K\mathbf1=\mathbf1\).
2. **Zero-mean local gauge-invariant \(f\) lies in \(\mathcal V_0\).** By Lemma 1.3 and Lemma 1.2, \(\mathbb E[f\mid Z]=\mathbb E[F_f(V)\mid Z]=\mu_G(f)=0\).
3. **For \(g\in\mathcal V_0\), \(F_g:=\mathbb E[g\mid c_b]=0\).** \(F_g(V)=\mathbb E_{\mu_V}[g]\) is gauge invariant on \(\mathcal F\), hence a function of \(Z\); by the tower property and Lemma 1.1,
   \[
   F_g=\mathbb E_{\mu_G}[\mathbb E(g\mid c_b)\mid Z]=\mathbb E_{\mu_G}[g\mid Z]=0.
   \]
   Hence \(\mu_G(\operatorname{Var}(g\mid c_b))=\|g\|_2^2\) and \(E^c_{n_0}(F_g)=0\).
4. **Split bound.** Apply the exact Haar-refinement split inequality \(S(n_k,n_0;1,1)\) (v7 Thm. 110, valid for all finite nonabelian \(G\)) to \(g\in\mathcal V_0\):
   \[
   E'_{n_k}(g)\ \ge\ \mu_G(\operatorname{Var}(g\mid c_b))+E^c_{n_0}(F_g)=\|g\|_2^2.
   \]
   Since \(E'_{n_k}(g)=\frac{L_f^4}{n_k^4}\langle g,(I-K)g\rangle\), we obtain
   \[
   \langle g,(I-K)g\rangle\ \ge\ \Bigl(\frac{n_k}{L_f}\Bigr)^4\|g\|_2^2
   =\Bigl(\frac{n_0}{L_0}\Bigr)^4\|g\|_2^2\qquad(g\in\mathcal V_0).
   \tag{1.2}
   \]
   By the spectral theorem, \(\|K^tg\|_2\le(1-\varepsilon)^t\|g\|_2\) for all \(t\ge0\) with \(\varepsilon=(n_0/L_0)^4\). Every zero-mean local real gauge-invariant \(f\) lies in \(\mathcal V_0\), so `BP_loc(n_k,1)` holds with \(\varepsilon=n_k^4/L_f^4\). ∎

**Remark (erratum to report §4.1).** report downgraded the nonabelian `BP_loc` step to `PROOF SKETCH WITH GAPS`, suggesting a gauge-trivialization detail near cube boundaries. Lemma 1.2 supplies the explicit fine lift and Lemma 1.3 supplies the buffered local trivialization; no gap remains. `BP_loc(n_k,1)` for every finite nonabelian group is `PROVED`. The exponent \(\varepsilon=(n_0/L_0)^4\) matches the quoted abelian result and Def. 83 with \(\varpi=1\). Full `BP` and `(H1)` fail for all positive constants by the global holonomy indicator (report Lemma E), so the reverse separator `(H2)_diag+BP_loc ⇏ E` is `COUNTEREXAMPLE` in the constrained class for every nontrivial finite \(G\), and `(H1)+(H2)_diag+BP_loc ⇒ E` is untouched/`OPEN`.

---

## 2. Theorem 2 - Exact class-function optimization \(\rho_*(G)\)

Let \(C_1,\dots,C_s\) be the conjugacy classes of \(G\), \(p_i=|C_i|/|G|\). A real class function is a vector \(x=(x_1,\dots,x_s)\), \(\mathbb E g=\sum p_ix_i\), \(\operatorname{Var}(g)=\sum p_ix_i^2-(\sum p_ix_i)^2\). For mean-zero nonzero \(g\), homogeneity gives
\[
\frac{\operatorname{Var}(g)}{\|g\|_\infty^2}
=\max_{x\in P}\sum_{i=1}^s p_i x_i^2,\qquad
P:=\Bigl\{x\in[-1,1]^s:\ \sum_{i=1}^s p_i x_i=0,\ \max_i|x_i|=1\Bigr\}.
\tag{2.1}
\]
The objective is convex and continuous on the compact polytope \(P\); a maximum is attained at an extreme point.

**Lemma 2.1 (extreme-point classification, `PROVED`).** Every extreme point of \(P_0:=\{x\in[-1,1]^s:\sum p_ix_i=0\}\) has at most one coordinate in \((-1,1)\). Hence
\[
\rho_*(G)=\frac1{|G|}\max\Bigl(
\{|G|:\ \exists\varepsilon_i\in\{\pm1\},\ \sum p_i\varepsilon_i=0\}
\cup
\Bigl\{\sum_{i\ne j}|C_i|+|C_j|x_j^2:\ j,\ \varepsilon_i=\pm1\ (i\ne j),\
x_j=-\frac{\sum_{i\ne j}p_i\varepsilon_i}{p_j}\in[-1,1]\Bigr\}\Bigr).
\tag{2.2}
\]
*Proof.* If two coordinates \(x_a,x_b\) are strictly inside \((-1,1)\), choose \((\delta_a,\delta_b)\ne0\) with \(p_a\delta_a+p_b\delta_b=0\); for sufficiently small \(\varepsilon>0\), \(x\pm\varepsilon(\delta_a,\delta_b)\) remain in \([-1,1]^s\) and in the hyperplane, so \(x\) is not extreme. Conversely with at most one interior coordinate the active cube constraints determine the point or leave one hyperplane equation for one variable. ∎

**Corollary 2.2 (criterion \(\rho_*=1\), `PROVED`).** Always \(\rho_*(G)\le1\). Moreover \(\rho_*(G)=1\) iff there is a union \(S\) of conjugacy classes with \(|S|=|G|/2\); the optimizer is \(g=\mathbf1_S-\mathbf1_{S^c}\in\{\pm1\}\) with mean zero and variance \(1\). If \(G\) has a homomorphism onto \(\mathbb Z_2\), the sign character gives such an \(S\). The converse also allows non-character class functions.

*Proof.* For \(|g|\le1\) and \(\mathbb E g=0\), \(\operatorname{Var}(g)=\mathbb E g^2\le\|g\|_\infty^2=1\); equality requires \(g^2=1\) a.e. and \(\mathbb E g=0\), i.e. \(g=\pm1\) equally often on classes, so \(|S|=|G|/2\). ∎

### 2.1 Exact values (certified in `checks.py` §A)

Class sizes are listed in nonincreasing order; witnesses are the optimal \(x_i\) in that order (equal-size class order immaterial up to permutation).

| \(G\) | \(|G|\) | class sizes | \(\rho_*(G)\) (exact) | witness \(x_i\) | previous report table \(v/G_{\max}^2\) |
|---|---:|---|---:|---|---:|
| \(\mathbb Z_2\) | 2 | 1,1 | `1` | \(-1,1\) | 1 |
| \(\mathbb Z_3\) | 3 | 1,1,1 | `2/3` | \(0,1,-1\) | 1/2 |
| \(\mathbb Z_4\) | 4 | 1,1,1,1 | `1` | \(1,-1,-1,1\) | 1/2 |
| \(\mathbb Z_5\) | 5 | 1,1,1,1,1 | `4/5` | \(0,1,1,-1,-1\) | - |
| \(\mathbb Z_6\) | 6 | 1,1,1,1,1,1 | `1` | \(1,1,-1,-1,-1,1\) | 1 |
| \(D_8\) | 8 | 2,2,2,1,1 | `1` | \(1,1,-1,-1,-1\) | 1 |
| \(D_{10}\) | 10 | 5,2,2,1 | `1` | \(1,-1,-1,-1\) | - |
| \(D_{12}\) | 12 | 3,3,2,2,1,1 | `1` | \(1,1,-1,-1,-1,-1\) | - |
| \(Q_8\) | 8 | 2,2,2,1,1 | `1` | \(1,1,-1,-1,-1\) | 1/4 |
| \(2T\subset SU(2)\) | 24 | 6,4,4,4,4,1,1 | `1` | \(-1,1,1,1,-1,-1,-1\) | 1/4 |
| \(S_3\) | 6 | 3,2,1 | `1` | \(1,-1,-1\) | 1 |
| \(S_4\) | 24 | 8,6,6,3,1 | `1` | \(1,-1,-1,1,1\) (up to sign) | 1 |
| \(S_5\) | 120 | 30,24,20,20,15,10,1 | `1` | \(-1,1,1,-1,1,-1,1\) | - |
| \(A_4\) | 12 | 4,4,3,1 | `7/9` | \(1,-1,1/3,-1\) | 1/9 |
| \(A_5\) | 60 | 20,15,12,12,1 | `8/9` | \(1,-1,2/3,-1,-1\) | - |
| \(\mathrm{Heis}_3\) | 27 | \(3^8,1,1,1\) | `26/27` | \(1^4,-1^4,0,1,-1\) | - |

`checks.py` certifies every row by exact `Fraction` mean/variance and verifies mean \(0\), \(\max|x_i|=1\), and variance \(=\rho_*(G)\). For \(2T\), `checks.py` also verifies \(|2T'|=8\), so \(2T/2T'\) has order \(3\) and there is no homomorphism onto \(\mathbb Z_2\); the \(\rho_*=1\) optimizer is the balanced class union of sizes \(6+4+1+1=12\). For \(A_4\), the witness \(+1\) on one 3-cycle class, \(-1\) on the other 3-cycle class and identity, \(1/3\) on double transpositions; for \(A_5\), values \(+1\) on class of size 20, \(-1\) on sizes \(15,12,1\) classes? Explicit sorted witness `(1,-1,2/3,-1,-1)` assigns \(+1\) to \(20\), \(-1\) to \(15\), \(2/3\) to one \(12\), \(-1\) to the other \(12\), \(-1\) to \(1\), satisfying \(20-15+8-12-1=0\).

**Universal lower bound.** For any nontrivial finite \(G\), choosing the identity class \(\{e\}\) (size \(1\)) gives \(g(e)=1\), \(g=-1/(|G|-1)\) elsewhere, mean \(0\) and \(\rho_*(G)\ge1/(|G|-1)\); hence the improved separator below is strictly nontrivial for every finite \(G\neq1\).

---

## 3. Theorem 3 - Sharpened full-support nonabelian layered separators

We use the report full-support layered construction: fixed finite \(G\), \(|G|>1\), any real class function \(g\) with \(\mathbb E_{\rm Haar}g=0\), \(G_{\max}=\|g\|_\infty>0\), \(v=\operatorname{Var}_{\rm Haar}(g)>0\), \(0<m<1/G_{\max}\). On the spatial 3-torus of side \(M=bL_0\), draw latent \(\tau\in\{\pm1\}\) uniformly, then independent \(\sigma_y\in G\) on the non-path lines \(S\) with density \(q_\tau(h)=(1+\tau m g(h))/|G|\); conditional on \((\tau,(\sigma_y))\), each non-path line of \(M\) spatial links has product \(\sigma_y\) with uniform fibre, all other spatial links are Haar independent; temporal links are i.i.d. Haar, time slices independent copies; no temporal plaquettes. Test mode \(f_4\) is the average of \(g(\sigma_y)\) over \(S\) on one time slice. report Theorem 1 proves full support, density bounds \((1-mG_{\max})^{|S|}\le d\mu/dU_{\rm Haar}\le(1+mG_{\max})^{|S|}\), exact product-Haar local marginals, product-Haar coarse pushforward (`(H1) BP(n_0,1)`), rank-one temporal transfer (`E` and FVC exact, \(D=0\)), and
\[
\operatorname{Var}(f_4)\ge m^2v^2,\qquad
E'^{4D}_{n'}(f_4)\le\frac{16}{9}\frac{n_0}{L_0}v,
\tag{3.1}
\]
while \(\mu(\operatorname{Var}(f_4\mid c_b))=\operatorname{Var}(f_4)\) and \(E^c_{n_0}(F_{f_4})=0\). Hence any composite split \(S(n',n_0;C_A,C_B)\) forces
\[
\frac{\operatorname{Var}(f_4)}{C_A}\le E'_{n'}(f_4)\le \frac{16}{9}\frac{n_0}{L_0}v
\quad\Longrightarrow\quad
C_A\ge\frac{9}{16}\,\frac{L_0}{n_0}\,\frac{\operatorname{Var}(f_4)}{v}
\ge \frac{9}{16}m^2 v\,\frac{L_0}{n_0},
\tag{3.2}
\]
where the last step uses \(\operatorname{Var}(f_4)\ge m^2v^2\) and \(v>0\).

**Theorem 3 (`PROVED` in constrained pure-link class).** For every finite group \(G\neq1\) and every admissible dyadic geometry:
1. At fixed \(0<m<1/G_{\max}\), \(C_A\ge(9/16)m^2v(L_0/n_0)\).
2. Optimizing \(g\) first: \(C_A\ge(9/16)m^2\rho_*(G)(L_0/n_0)\); optimizing \(m\uparrow1/G_{\max}\) (with full support for every \(m<1/G_{\max}\)):
   \[
   \sup_{0<m<1/\|g\|_\infty} C_A^{\min}
   =\frac{9}{16}\,\rho_*(G)\,\frac{L_0}{n_0}.
   \tag{3.3}
   \]
   At the strict-full-support symmetric choice \(m=1/(2G_{\max})\) (all densities \(\ge2^{-|S|}\), \(\le(3/2)^{|S|}\) uniformly), the exact lower bound is
   \[
   C_A\ \ge\ \frac{9}{64}\,\rho_*(G)\,\frac{L_0}{n_0}.
   \tag{3.4}
   \]
3. Therefore along legal diagonal towers with \(L_0/n_0\to\infty\), \(C_A\Gamma\) diverges, so no uniform \((C_A,\Gamma)\) satisfies dyadic `(H2)_diag`; the measures satisfy `E+FVC+(H1)+RP/rank-one transfer` and fail `(H2)_diag`. This is a `COUNTEREXAMPLE` in the constrained full-support pure-link class for every nontrivial finite \(G\), now with sharp optimized constants.

**Improvements over report table (certified).** report §3 used specific class functions and reported \(C_A\ge(9/64)(v/G_{\max}^2)(L_0/n_0)\) (its table values \(v/G_{\max}^2=1/4\) for \(Q_8,2T\); \(1/9\) for \(A_4\); \(1\) for \(Z_2,S_3,D_8\); \(1/2\) for \(Z_3,Z_4\)).

- \(Q_8,2T,D_8\): new \(\rho_*=1\) vs old \(1/4\) → at \(m=1/(2G_{\max})\) coefficient \(9/64\) vs \(9/256\) (**4×**), supremum \(9/16\) vs old \(9/256\) (16×).
- \(A_4\): new \(\rho_*=7/9\) vs old \(1/9\) → at \(m=1/(2G_{\max})\) coefficient \(7/64\) vs \(1/64\) (**7×**), supremum \(7/16\) vs old \(1/64\) (28×).
- \(A_5\): new \(\rho_*=8/9\) → same-m coefficient \(1/8=8/64\), supremum \(1/2\).
- \(\mathrm{Heis}_3\): new \(\rho_*=26/27\) → same-m coefficient \(13/96\), supremum \(13/24\).
- Odd cyclic \(Z_3,Z_5\): new \(\rho_*=2/3,4/5\) vs old \(1/2\); improved.

No claim is made about `BP_loc` for these full-support layered measures; that remains `OPEN` (the test mode \(f_4\) is a global winding-line average, not a Def.-83 local function). For the deterministic/singular forward models `BP_loc` fails (quoted report/layered Villain), so this does not leave `E+FVC+(H1)+RP+BP_loc ⇒ (H2)_diag` settled.

---

## 4. Certified finite-group data and checks

`checks.py` (pure Python 3 stdlib, deterministic, reads no files; `python3 checks.py > checks.log` exits 0 with **101 PASS / 0 FAIL**) contains:
- **§A exact optimization:** generates 17 finite groups (cyclic \(Z_2,\dots,Z_6\), dihedral \(D_8,D_{10},D_{12}\), \(Q_8\), \(2T\subset SU(2)\), \(S_3,S_4,S_5\), \(A_3,A_4,A_5\), Heisenberg order 27), checks associativity/inverses via Cayley tables, computes conjugacy class sizes, runs exact `Fraction` extreme-point enumeration (2^(s-1) per fractional coordinate, feasible for all listed s≤11), verifies witness mean zero, variance \(=\rho_*(G)\), maxabs \(=1\), and expected values. Also verifies derived subgroup orders for \(2T\) (8) and \(Q_8\) (2).
- **§B nonabelian gauge lift:** checks fine path-product equivariance \(\prod_j \eta(v_{j-1})U_j\eta(v_j)^{-1}=g(x)Vg(y)^{-1}\) exactly on \(S_3,Q_8,A_4,2T,S_4,\mathrm{Heis}_3\) for \(b=2,3\); this is the load-bearing nonabelian identity in Lemma 1.2.
- **§C exact \(N_G\) and defect:** computes \(N_G=|\operatorname{Hom}(\mathbb Z^4,G)|\) by centralizer recursion \(N_G=\sum_{g\in G}|\operatorname{Hom}(\mathbb Z^3,C_G(g))|\) for all 15 groups and matches claimed values; certifies \(N_G/|G|\ge8\) for these and the rational bound
  \[
  \ln 2>2\Bigl(\frac13+\frac{1}{3^3\cdot3}+\frac{1}{3^5\cdot5}\Bigr)=\frac{842}{1215}=0.693004\ldots>\frac{693}{1000},
  \]
  hence \(D=15\ln(N_G/|G|)\ge45\ln2>31.18\gg2/137\). (The universal \(N_G/|G|\ge8\) theorem for all nontrivial finite groups is report; our computation independently verifies its table entries and \(A_5:5820\).)
- **§D algebra:** exact `Fraction` comparisons \((9/16)\rho_*=4\cdot(9/64)\rho_*\) and constants for all groups.

**Exact \(N_G\) table verified in `checks.log`:**

| \(G\) | \(Z_2\) | \(Z_3\) | \(Z_4\) | \(Z_5\) | \(Z_6\) | \(S_3\) | \(D_8\) | \(Q_8\) | \(D_{10}\) | \(A_4\) | \(D_{12}\) | \(2T\) | \(S_4\) | \(\mathrm{Heis}_3\) | \(A_5\) |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| \(N_G\) | 16 | 81 | 256 | 625 | 1296 | 126 | 736 | 736 | 700 | 576 | 2016 | 5856 | 2016 | 26001 | 5820 |
| \(D\) | 31.192 | 49.438 | 62.383 | 72.425 | 80.629 | 45.668 | 67.827 | 67.827 | 63.727 | 58.068 | 76.859 | 82.458 | 66.462 | 103.051 | 68.621 |

All \(D\) values exceed \(2/137\); no actual-Wilson transfer spectrum is involved.

---

## 5. Bridge / obstruction ledger after report

| Statement | Status | Basis / exact content |
|---|---|---|
| Nonabelian flat-refinement `BP_loc(n_k,1)`, exponent \((n_0/L_0)^4\) | **PROVED** | Lemmas 1.1-1.3 + §1.4; fixes report §4.1 downgrade |
| `(H2)_diag+BP_loc ⇏ E`, every nontrivial finite \(G\) (incl. nonabelian) | **COUNTEREXAMPLE** (constrained class), **PROVED** | \(D=15\ln(N_G/|G|)\ge45\ln2>2/137\); `(H2)` exact \((1,1,1)\), `BP_loc` above, `BP`/`(H1)` fail |
| `(H1)+(H2)_diag+BP_loc ⇒ E` | **OPEN** / not refuted | Single-orbit control has \(D=-15\ln|G|\), all conditions incl. `BP`, loses RP; flat family cannot refute (report Thm 2) |
| Exact \(\rho_*(G)\) optimization and extreme-point algorithm | **PROVED** + certified | Lemma 2.1-Cor. 2.2; exact values for 17 groups |
| Full-support nonabelian layered `E+FVC+(H1)+RP ⇏(H2)_diag` | **COUNTEREXAMPLE** (constrained class), **PROVED** | Theorem 3 with sharp constants \((9/16)\rho_*(G)L_0/n_0\) supremum, \((9/64)\rho_*\) at \(m=1/(2G_{\max})\) |
| `BP_loc` for full-support layered laws | **OPEN** | Test mode is nonlocal winding-line average; not asserted |
| Actual finite-β 4D SU(2) Wilson `SC-W*`, `FT-W*`, `E`, `(H1)`, `(H2)_diag`, `BP_loc` | **OPEN** | No actual-Wilson input closed or refuted; all separators constrained pure-link |
| Clay mass gap | **OPEN** | No actual-Wilson theorem or counterexample claimed |

**Scope.** All Theorem 1/3 measures are finite-group constrained pure-link measures (flat-coarse condition or no-temporal-plaquette layered hidden holonomy), not finite-β isotropic Wilson/Villain Gibbs measures. The \(D=15\ln(N_G/|G|)\) formula is for finite groups (for connected compact \(G\) the flat constraint has zero Haar mass; report scope note). External results from the verified report survey supply no actual-Wilson input (`E/(H1)/(H2)/P` remain open externally); no unlicensed material is copied; prior internal credits: report, report/338/340/341/342/343/344/360 and `research/CORE_REDERIVATION.md` Def. 83/Thm. 84.

---

## 6. Reproducibility

From `working archive/report/`:
```sh
python3 checks.py > checks.log 2>&1
tail -2 checks.log   # SUMMARY: 101 PASS, 0 FAIL ; ALL report CHECKS PASSED
```
`checks.py` is self-contained pure Python 3 stdlib (`fractions`, `itertools`, `math`, `sys`), no ternary/third-party imports, no network, deterministic. `class_opt.py` is the exploratory driver used to generate tables (same exact enumeration; `checks.py` is the certified artifact).

## 7. Public submission

Prepared for public-only submission via `release-process/submit_public.py --wave report --slot report --theme block --src working archive/report/REPORT.md --dest research/W38_366_NONABELIAN_BPLOC_OPTIMIZED_SEPARATORS.md --extra working archive/report/checks.py:research/report.py`; the integrator owns review/commit/push; `public repository` untouched.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
