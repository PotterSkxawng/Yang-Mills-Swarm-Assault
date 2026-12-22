# WALLS_BRIDGE_ATTACK - Smith E/FVC versus One Cube diagonal `(H2)`/`BP_loc`: pure-link gauge separation and exact remaining bridges

**Labels:** `QUOTE`, `PROVED`, `PROVED-CONDITIONAL`, `PROOF SKETCH WITH GAPS`, `NUMERICAL`, `COUNTEREXAMPLE`, `CONJECTURE`, `OPEN`.

---

## 0. Verdict at a glance

1. **For the actual finite-\(\beta\) 4D SU(2) Wilson measures along Smith's weak-coupling tuning, neither implication is proved in either direction (`OPEN`).** mass-gap route is `E ⇔ FVC` up to dyadic dilation (`QUOTE`/`PROVED`, report); mass-gap routeI is diagonal `(H2)_diag` plus the already quoted `(H1)` of Cor. 166, with `(H1)+(H2) ⇒ BP ⇒ BP_loc` (`QUOTE` v7 Cor. 102/Thm. 84). No theorem transfers the finite-box transfer-trace/purity datum `E` to the cube-resampling/split constants `(H2)`, or conversely.

2. **New pure-link gauge separation (`PROVED`, constrained gauge class; no external superselection labels).** On the 4D \(\mathbb Z_2\) lattice torus with fine spacing \(a_0/b\), \(b=2^k\), coarse side \(L_0\ge 2n_0+4\), take the pure-link gauge-invariant weight
   \[
   W(U)=\mathbf 1\{c_b(U)\ \text{is a flat coarse }\mathbb Z_2\text{ connection}\},
   \]
   where \(c_b\) is the straight-path block map of side \(b\). This is the unnormalised Haar refinement of the \(\beta=\infty\) flat \(\mathbb Z_2\) gauge law. Then:
   - **`(H2)` holds exactly at every dyadic split** with \(C_{A,j}=C_{B,j}=1\), \(\Gamma=1\);
   - **`BP_loc(n_k,1)` holds on the fine torus** with \(n_k=b n_0\), \(L_k=bL_0\);
   - **Smith's defect fails uniformly:** \(D=16\log Z(S)-\log Z(2S)=45\log 2=31.1916\ldots\gg 2/137\approx0.01460\);
   - **full `BP(n_k,\varpi)` and coarse `(H1)` fail** for every \(\varpi>0\) (global holonomy mode).

   Hence `(H2)_diag + BP_loc ⇏ E` even in a pure-link gauge-invariant Haar-refinement class, and `(H2)+BP_loc ⇏ BP/H1`. This strengthens the report extended-label counterexample (where the obstruction was an external classical label) and the bare flat-law observation (where `BP_loc` was vacuous); here local gauge-invariant functions are nonconstant and `BP_loc` is genuinely satisfied.

3. **Scope caveat (decisive for interpreting item 2).** The new witness is a constrained pure-link gauge model, **not** a finite-\(\beta\) Wilson Gibbs measure on \(\mathbb Z_2\)/SU(2) links with smooth plaquette weight. Therefore it does **not** refute `(H2)+BP_loc ⇒ E` for actual finite-\(\beta\) 4D SU(2) Wilson measures. It proves that any such proof must use finite-temperature Wilson dynamics beyond gauge invariance, Haar refinement, exact split constants and local Poincaré: in particular it must exclude exact topological/holonomy degeneracy (unique vacuum) and control excited multiplicity/thermal trace, i.e. a Wilson-specific `FB`-type input. The toy has `(H1)` failing, so `(H1)+(H2)+BP_loc ⇒ E` is **not** refuted and remains `OPEN`.

4. **No pure-link gauge counterexample to `E ⇒ (H2)/BP_loc` was found; that direction remains `OPEN` even in the constrained gauge class.** The structural obstruction is operator-theoretic: `E` constrains transfer matrices on dyadic boxes (`T_i` in the time direction, and their traces), whereas `(H2)`/`BP_loc` concern the space-time cube conditional-expectation operator \(K\) and the off-diagonal block \(L'_{HV}\) of the split Dirichlet form (`QUOTE`/`PROVED`, `H2_RP_SPECTRAL`). Reflection positivity says \(T\ge0\); it neither signs nor bounds \(L'_{HV}\). Proving `E ⇒ H2/BP_loc` still needs control of all intermediate non-Wilson laws and a transfer-to-cube Poincaré bridge `RB`.

5. **Conditional bridges isolate exactly what remains.**
   - `RB` (transfer/cube bridge): `E` on dyadic boxes \(\Rightarrow\) split constants `(H2)_diag` and `BP_loc` on a diagonal Wilson tower. **Not proved.**
   - `FB` (finite-box thermal/multiplicity + unique-vacuum bridge): `BP_loc` (or `(H1)+(H2)`) \(\Rightarrow\) `E`/FVC. **Not proved for actual Wilson**; item 2 shows it cannot be replaced by abstract gauge/Haar/positivity hypotheses alone.
   - For actual Wilson, `RP + simple vacuum + uniform gap + BP_loc + (H2) + twists ⇏ E` in an extended class with growing inert multiplicity (`COUNTEREXAMPLE`, report); finite-\(\beta\) Wilson must rule out that mechanism quantitatively.

---

## 1. Pinned walls and quantifiers

### 1.1 mass-gap route - Smith `E` and FVC (`QUOTE`)

Fix \(G=SU(2)\), faithful representation, exact-shooting bare coupling \(\beta_N(h)\), spacing \(a_N=L^{-N}\), periodic 4-tori of physical side \(S\in2M_{\rm B}\mathbb N\), and
\[
Z_N(S)=Z_{\Lambda_N(S),\beta_N(h)},\qquad
D_N(h;S):=16\log Z_N(S)-\log Z_N(2S).
\tag{1.1}
\]
`E` is
\[
\exists\,\ell_0\in2M_{\rm B}\mathbb N,\ \exists K,\quad
D_N(h;\ell_0)\le \frac2{137}\quad\forall N\ge K.
\tag{E}
\]
Smith's telescoping identity gives \(D_N(h;S)=\sum_{i=0}^3 w_i b_i(S)\), \(w_i=2^{3-i}\), \(b_i\ge0\), with \(b_i(S)=2\log\operatorname{Tr}A_i-\log\operatorname{Tr}A_i^2\) on the four transverse spatial tori \(\mathbb T_i(S)\) (`QUOTE`, `FVC_THEOREM` §1.1-1.2; `WILSON_IMPLICATIONS` (1.2)). FVC is the exact gap-thermal-flux/twist package of `FVC_THEOREM` Theorem 2.2; `FVC ⇒ E` on the same box and `E ⇒ FVC` on the dyadic box \(2^j\ell_0\), \(j\ge12\), are `PROVED` (`QUOTE` report Thm. 2.5). Thus mass-gap route is the single actual-Wilson weak-coupling datum \(E\iff\) FVC (dyadic), equivalently along-tuning `(B^\circ)`/`(M^\circ)` up to dyadic shift/tuning match (`QUOTE`, report).

### 1.2 mass-gap routeI - One Cube diagonal `(H2)` and `BP_loc` (`QUOTE`)

On \(\Lambda_L\), with cube conditional expectations \(P_x\) given links outside \(V_x\), \(K=L^{-4}\sum_x P_x\), and \(E_n(f)=n^{-4}\sum_x\mu((f-P_xf)^2)\):
\[
BP(n,\varpi):\quad \varpi\,\mathrm{Var}_\mu(f)\le E_n(f)\quad\forall\text{ real gauge-invariant }f;
\tag{1.2}
\]
`BP_loc(n,\varpi)` is the same inequality via \(\|K^tf-\mu(f)\|_2\le(1-\varepsilon)^t\|f-\mu(f)\|_2\) for local real gauge-invariant \(f\), \(\varepsilon=\varpi n^4/L^4\) (`QUOTE`, `CORE_REDERIVATION` Def. 83). For a block map \(c\) with coarse cube \(n\), fine cube \(n'=bn\) (dyadic \(b=2\) at each step),
\[
S(n',n;C_A,C_B):\quad
\frac{\mu'(\mathrm{Var}(f\mid c))}{C_A}+\frac{E^c_n(F_f)}{C_B}\le E'_{n'}(f)
\quad\forall\text{ real }f\in\mathcal A',
\tag{1.3}
\]
\(F_f\circ c=E[f\mid c]\). `(H1)` is coarse `BP(n_0,\varpi_0)`; `(H1)+(H2)` with \(C_{A,j}\le C_A\), \(\prod_{i=j}^k C_{B,i}\le\Gamma\) gives `BP(n_k,\varpi)` with \(\varpi=\min(\varpi_0,1/C_A)/\Gamma\), hence `BP_loc` (`QUOTE`, v7 Cor. 102; `CORE_REDERIVATION` §1.8). Cor. 166 supplies `(H1)` `BP(n_0,1/2)` for the coarsest straight-path block law whenever \(k\ge12\), \(0\le\beta_k\le k+2\), \(2n_0+4\le L_{0,k}\le e^{2^k/(17k)}\) (`QUOTE`, `THEOREM_A_TO_SMITH` §2.1). On a diagonal all-tori family, the exact missing analytic input is `(H2)_diag` (`THEOREM_A_TO_SMITH` §2.2), including all intermediate non-Wilson laws \(\mu^{(j)}\).

**Quantifier warning.** mass-gap route's \(E\) is a finite-box partition-function defect along Smith's exact-shooting family; mass-gap routeI's `(H2)` is a scale-by-scale Dirichlet-form split inequality along a dyadic block tower at coupling \(\beta_k\), and `BP_loc` is a local cube-chain Poincaré statement on large tori. Even when the same Wilson fine measure can be placed in both frameworks (up to relabeling \(a_k=L^{-N}\), \(\beta_k=\beta_N(h)\)), the two conditions constrain different operators and different observables.

---

## 2. Verified arrows and operator obstruction (`QUOTE`/`PROVED`)

1. **mass-gap route equivalences (`QUOTE`/`PROVED`).** `E ⇔` FVC on a dyadic box \(2^j\ell_0\) (`j≥12` for the uniform implication `E⇒FVC`). `E⇒(B^\circ),(M^\circ)` at fixed dyadic side \(2^{11}\ell_0\): \(D\le 6.686\times10^{-5}<1/8192\), and \(X\le\psi\le b_3\le D\) (`PROVED`, report §2). `(B^\circ)` along tuning plus universal `MAC(2)`/v4 ascent gives `E` at a larger side (`PROVED-CONDITIONAL` on tuning/trajectory matching; report). These do not involve mass-gap routeI.

2. **mass-gap routeI consumer chain (`QUOTE`/`PROVED-CONDITIONAL`).** Cor. 166 `(H1)` + `(H2)_diag` with uniform \(C_A,\Gamma\) \(\Rightarrow\) diagonal `BP(n_k,\varpi)` (`QUOTE` v7 Cor. 102), hence `BP_loc` (`QUOTE` Thm. 84(i)), hence continuum spectral gap \(m_*=16\varpi/(625e^2\ell)\) for every Def.-44 limit; if the limit is nontrivial and the observable AC/boundedness regularity holds, a mass gap (`PROVED-CONDITIONAL` on `(H2)_diag` + Def.-44 existence/nontriviality/regularity; `THEOREM_A_TO_SMITH` §2). None of these hypotheses implies `E`.

3. **No transfer-to-cube bridge is supplied by reflection positivity or a gap.** In the exact operator form of `(H2)` (`QUOTE`/`PROVED`, `H2_RP_SPECTRAL` Thms. 1-2), on \(L^2(\mu')=H\oplus V\), \(H=L^2(\sigma(c))\), \(Q=UU^*\), \(\Pi_V=I-Q\),
   \[
   L'=\begin{pmatrix}L'_{HH}&L'_{HV}\\L'_{VH}&L'_{VV}\end{pmatrix},\qquad
   S(n',n;C_A,C_B)\iff C_A^{-1}\Pi_V+C_B^{-1}T_c\le L'.
   \tag{2.1}
   \]
   The difficulty is the off-diagonal block \(L'_{HV}\) (exterior information beyond coarse variables) and the Schur complement \(S_H(a)=L'_{HH}-L'_{HV}(L'_{VV}-aI)^{-1}L'_{VH}\). Reflection positivity gives \(T'\ge0\) for the time transfer operator; the cube-chain operator \(K\) is an average of overlapping space-time conditional expectations and does not commute with \(T'\). RP does not sign or bound \(L'_{HV}\) (exact \(L^2\) tests in `H2_RP_SPECTRAL` §2 show RP Ising/Gaussian models with \(C_A C_B\) large / \(>1\)). `E` supplies finite-box transfer gaps/traces on dyadic tori, not a bound on \(L'_{HV}\) or on the intermediate tower laws \(\mu^{(j)}\).

4. **A uniform transfer gap does not bound a trace by itself.** A gap gives each excited eigenvalue \(\lambda_j\le e^{-a\Delta}\), but the number/weights of excited states are uncontrolled; `E` requires the sum \(\sum\lambda_j^{n}\le t_i\sim10^{-3}\). Conversely `(H2)`/`BP_loc` gives a Dirichlet-form/Poincaré gap for `K`, not a free-energy/trace comparison. In an extended label model with a growing inert multiplicity \(M_k\), RP + simple vacuum + uniform gap + `BP_loc` + `(H2)` hold while \(D_k=15\log M_k-14+o(1)\to\infty\) (`COUNTEREXAMPLE`, report §4.3). This is why `BP_loc/ (H2) ⇒ E` needs a genuinely Wilson-specific multiplicity/thermal input.

---

## 3. New pure-link gauge separation (`PROVED`)

### 3.1 The constrained Haar-refinement model

Let \(G=\mathbb Z_2\), coarse torus \(\Lambda_{L_0}\) with \(V=L_0^4\) sites, coarse side \(L_0\) even with \(L_0\ge 2n_0+4\), and let \(b=2^k\), \(k\ge1\). Let \(\Lambda_{bL_0}\) be the fine torus with spacing \(a_0/b\); its links are partitioned into the \(E_c=4V\) disjoint straight paths of length \(b\) of the composite block map \(c_b:\{\pm1\}^{E_f}\to\{\pm1\}^{E_c}\), \(E_f=4b^4V\). On \(\Lambda_{bL_0}\) define the unnormalised weight and probability measure
\[
W(U):=\mathbf 1\{c_b(U)\in\mathcal F_{L_0}\},\qquad
d\mu(U)=\frac{W(U)}{Z_0}\,dU_{\rm Haar},\qquad
Z_0:=\int W\,dU_{\rm Haar},
\tag{3.1}
\]
where \(\mathcal F_{L_0}\subset\{\pm1\}^{E_c}\) is the set of flat coarse \(\mathbb Z_2\) connections: \(dV=0\) on every coarse plaquette. This is exactly the unnormalised pull-back of the \(\beta=\infty\) flat \(\mathbb Z_2\) gauge weight on \(\Lambda_{L_0}\) along the Haar refinement \(c_b\). It is pure-link, gauge-invariant, has no external label, and equals the iterated dyadic Haar refinement of the flat coarse law at each step.

### 3.2 Lemma A - exact flat count and defect (`PROVED`)

For \(L_0\ge2\), the number of flat \(\mathbb Z_2\) connections on \(\Lambda_{L_0}\) is
\[
|\mathcal F_{L_0}|=|\ker(d:C^1\to C^2)|
=|B^1|\,|H^1(\mathbb T^4;\mathbb Z_2)|
=2^{V-1}\cdot 2^4=2^{V+3}.
\tag{3.2}
\]
Under fine product Haar, the \(E_c=4V\) coarse block products \(V_e=c_b(U)_e\) are independent uniform bits (the \(b\) links on each block path are disjoint). Hence
\[
Z(S)=Z_0=\frac{|\mathcal F_{L_0}|}{2^{4V}}
=2^{V+3-4V}=2^{-3V+3}.
\tag{3.3}
\]
For the doubled box \(2S\) at the same cutoff, the coarse torus is \(\Lambda_{2L_0}\), \(V'=(2L_0)^4=16V\), so
\[
Z(2S)=2^{-3(16V)+3}=2^{-48V+3}.
\tag{3.4}
\]
Therefore
\[
D=16\log Z(S)-\log Z(2S)
=\bigl(16(-3V+3)-(-48V+3)\bigr)\log2
=45\log2=31.191623\ldots>\frac2{137}.
\tag{3.5}
\]
The defect is independent of \(L_0,b,k\) and exceeds the threshold by a factor \(45\log2/(2/137)=2136.6\ldots\). Thus `E` fails in this model for every admissible box and every cutoff. (For orientation: a fixed single holonomy orbit would give \(D=-15\log2\), so the positive defect above comes from the 16 centre/holonomy sectors; the all-sector flat coarse law is the \(\beta\to\infty\) limit of the RP \(\mathbb Z_2\) Wilson measure on the coarse torus, though we do not claim reflection positivity of the fine Haar refinement here.)

### 3.3 Lemma B - `(H2)` exact with \(C_A=C_B=1,\Gamma=1\) (`PROVED`)

Let \(\mu^{(j)}\) be the law of coarse block products at block side \(2^j\) on \(\Lambda_{2^jL_0}\), \(j=0,\dots,k\); \(\mu^{(0)}\) is the flat law on \(\Lambda_{L_0}\) and \(\mu^{(k)}=\mu\) above. Iterated Haar refinement agrees with a single block side \(2^k\) refinement because block paths of length \(2^k\) are disjoint and the conditional Haar constraints compose. At each dyadic step \((\mu^{(j)},c_j)\) is a Haar refinement of \(\mu^{(j-1)}\) with blocks of side \(2\), and \(n_j=2^j n_0=2n_{j-1}\). By v7 Theorem 110 (`QUOTE`, `SOLVABLE_TESTBED` M1; `H1_PROBE` Cor. 111):
\[
E^{(j)}_{n_j}(f)\ge \mu^{(j)}(\mathrm{Var}(f\mid c_j))+E^{c_j}_{n_{j-1}}(F_f)
\quad\forall\text{ real gauge-invariant }f,
\tag{3.6}
\]
so \(S(n_j,n_{j-1};1,1)\) holds at every step. Hence `(H2)` holds with \(C_{A,j}=C_{B,j}=1\) for all \(j\), and \(\Gamma=1\).

The same theorem applied directly to the composite refinement \(c_b\) with fine cube \(n_k=b n_0\) and coarse cube \(n_0\) gives
\[
E'_{n_k}(f)\ge \mu(\mathrm{Var}(f\mid c_b))+E^c_{n_0}(F_f).
\tag{3.7}
\]

### 3.4 Lemma C - `BP_loc(n_k,1)` holds on the fine torus (`PROVED`)

Let \(L_f=bL_0\), \(L_k=L_f\), \(n_k=bn_0\); legal geometry \(L_f\ge2n_k+4b\) follows from \(L_0\ge2n_0+4\).

**Step 1 (sector mean-zero subspace).** Let \(h\in(\mathbb Z_2)^4\) be the coarse holonomy class of the flat coarse connection \(V=c_b(U)\) (the product around four noncontractible coarse loops). It is a global \(\mathbb Z_2^4\) label; the 16 classes have equal \(\mu\)-mass. For any cube \(V_x\) of side \(n_k\) on the fine torus, its complement contains, for each of the four directions, a noncontractible coarse loop of block paths entirely outside \(V_x\): the cube spans at most \(n_0+1\) consecutive coarse block indices in each direction, while \(L_0\ge2n_0+4\), leaving margin. Hence \(h\) is measurable with respect to the fine links outside \(V_x\), for every \(x\). Define
\[
\mathcal V_0=\{g\in L^2(\mu):\ E_\mu[g\mid h]=0\ \ \forall h\}.
\tag{3.8}
\]
Because \(h\) is measurable with respect to the outside \(\sigma\)-field of every cube, \(P_x g\in\mathcal V_0\) whenever \(g\in\mathcal V_0\); hence \(K\mathcal V_0\subset\mathcal V_0\). Also every zero-mean local \(f\) lies in \(\mathcal V_0\): a local \(f\) depends on links in a box of side \(\le L_f/2\), whose projection in block coordinates has side \(\le L_0/2+1<L_0\) (contractible). Conditional on any coarse flat connection \(V\), that projection is pure gauge; the fine conditional Haar law on the block paths meeting the box is gauge-equivalent to the trivial-coarse-connection law and is independent of the global holonomy \(h\). Therefore \(E_\mu[f\mid h]=\mu(f)\).

**Step 2 (split bound on \(\mathcal V_0\)).** For \(g\in\mathcal V_0\), \(F_g=E[g\mid c_b]\) is a coarse gauge-invariant function depending on coarse links in the projected contractible box; on the flat coarse law it is constant. More algebraically, \(E[g\mid V]=E[E(g\mid h)\mid V]=0\) on all flat \(V\). Thus in (3.7) both \(\mu(\mathrm{Var}(g\mid c_b))=\mathrm{Var}(g)\) and \(E^c_{n_0}(F_g)=0\), giving
\[
E'_{n_k}(g)\ge \mathrm{Var}(g)\qquad\forall g\in\mathcal V_0.
\tag{3.9}
\]
On a torus \(\Lambda_{L_f}\), \(E'_{n_k}(g)=(L_f^4/n_k^4)\langle g,(I-K)g\rangle\). Since \(K\) is self-adjoint, preserves \(\mathcal V_0\), and satisfies \(K\mathbf1=\mathbf1\), (3.9) gives
\[
\langle g,(I-K)g\rangle\ge \frac{n_k^4}{L_f^4}\|g\|_2^2\qquad
\forall g\in\mathcal V_0\cap L^2_0(\mu).
\tag{3.10}
\]
By the spectral theorem, \(\|K^t g\|_2\le(1-\varepsilon)^t\|g\|_2\) with \(\varepsilon=(n_k/L_f)^4=(n_0/L_0)^4\), for all \(g\in\mathcal V_0\cap L^2_0\) and all \(t\ge0\). Every zero-mean local real gauge-invariant \(f\) lies in \(\mathcal V_0\), so
\[
BP_{\mathrm{loc}}(n_k,1)\qquad\text{holds on }\Lambda_{bL_0},\quad
\varepsilon=\frac{n_k^4}{L_f^4}=\Bigl(\frac{n_0}{L_0}\Bigr)^4.
\tag{3.11}
\]
(For \(n_0=2,L_0=8\), \(\varepsilon=1/256\); in the general diag tower \(n_k=2^kn_0,L_k=2^kL_0\) the ratio is constant.)

### 3.5 Lemma D - full `BP` and `(H1)` fail (`PROVED`)

Let \(\chi_h(U)=\chi(c_b(U))\) be a nontrivial \(\mathbb Z_2^4\) holonomy character (a global, gauge-invariant nonlocal function). It has \(\mathrm{Var}_\mu(\chi_h)=1\). For every cube \(V_x\), its outside links determine \(h\) as in Lemma C Step 1, so \(P_x\chi_h=\chi_h\) and \(E_{n_k}(\chi_h)=0\). Hence full `BP(n_k,\varpi)` fails for every \(\varpi>0\). Similarly, on the coarse flat law, any nonconstant holonomy function \(F(h)\) has \(E^c_{n_0}(F)=0<\varpi_0\mathrm{Var}(F)\), so coarse `BP(n_0,\varpi_0)` (i.e. `(H1)`) fails for every \(\varpi_0>0\), matching v7 Prop. 132(iii) and H1_PROBE.

### 3.6 Corollary - pure-link gauge separation (`PROVED`; `COUNTEREXAMPLE` in constrained gauge class)

For every \(k\ge1\), every \(n_0\ge2\), every even \(L_0\ge2n_0+4\), and \(b=2^k\), the fine pure-link gauge measure (3.1) satisfies simultaneously:
\[
\boxed{\quad (H2)\text{ exact at all dyadic steps with }(C_A,C_B,\Gamma)=(1,1,1),
\quad BP_{\mathrm{loc}}(n_k,1)\text{ holds},\quad E\text{ fails }(D=45\log2),\quad BP\text{ and }(H1)\text{ fail}.\quad}
\tag{3.12}
\]
Consequences:
- `(H2)+BP_loc ⇏ E` even in a pure-link gauge-invariant Haar-refinement class with no external labels;
- `(H2)+BP_loc ⇏ BP/H1`;
- `(H2)` does not force `E` on its own even with `BP_loc` true.
- **Not refuted:** `(H1)+(H2)+BP_loc ⇒ E` (since `(H1)` fails here), and any finite-\(\beta\) 4D SU(2)/Z2 Wilson Gibbs implication (the measure (3.1) is singular: a coarse-flat constraint).
- **Reflection positivity:** not claimed for the fine measure (3.1); only the coarse \(\beta=\infty\) flat law is a limit of RP Wilson measures. The separation therefore already holds without RP; adding RP cannot by itself yield the converse unless it excludes the flat holonomy degeneracy (which the all-sector flat coarse limit itself does not).

---

## 4. Why actual finite-\(\beta\) Wilson remains independent; minimal bridge ledger

### 4.1 `E ⇒ (H2)/BP_loc` (`OPEN`)

What `E` gives (`QUOTE`/`PROVED`, Smith/report):
- on the four transverse spatial tori \(\mathbb T_i(\ell_0)\), a uniform transfer gap and small two-time/trace brackets \(b_i\le D/w_i\);
- on all dyadic boxes \(2^j\ell_0\), gaps \(\ge\ell_0^{-1}\log(3425/3416)\) and excited-trace bounds \(\theta_i(2^{j-1}\ell_0)\le O(q^{2^{j-1}})\), uniformly in cutoff;
- shifted `(B^\circ)/(M^\circ)` at \(2^{11}\ell_0\) and dyadic FVC on \(2^j\ell_0\), \(j\ge12\).

What `(H2)`/`BP_loc` needs:
- split constants \(C_{A,j},C_{B,j}\) at **every** dyadic step of the straight-path tower, including intermediate non-Wilson laws \(\mu^{(j)}\);
- a bound on the off-diagonal block \(L'_{HV}\) / Schur complement (2.1) at every scale and torus;
- for `BP_loc`, a cube-resampling Poincaré contraction on all large tori at each cutoff.

`E` controls only the fine Wilson transfer traces on a family of cubic boxes; it gives no bound on intermediate tower laws, no control of \(L'_{HV}\), and no all-torus cube-chain inequality. Reflection positivity does not supply any of these (`H2_RP_SPECTRAL` §2; report §4.2). A sufficient bridge is therefore:

> **`RB` (transfer/cube/H2 bridge; not proved).** Along the common Smith/One-Cube Wilson tuning, `E` on dyadic boxes implies that there exist \(n_k a_k\le\ell\), \(\varpi>0\), \(C_A<\infty\), \(\Gamma<\infty\) such that the diagonal straight-path tower of the fine Wilson measures satisfies `(H2)_diag` with uniform \(C_{A,j}\le C_A\), \(\prod C_{B,j}\le\Gamma\), and hence `BP_loc(n_k,\varpi)` by Cor. 102/Thm. 84.

No pure-link gauge counterexample to `E ⇒ BP_loc/H2` was found in this attack; we leave it `OPEN` for both constrained gauge and actual Wilson classes. The rank-two PSTS witness (`COUNTEREXAMPLE`, report §3.1) and the flat constraint show that transfer positivity, a simple vacuum and a gap alone cannot prove `RB`; Wilson locality/RG control of intermediate laws is essential.

### 4.2 `(H2)/BP_loc ⇒ E` (`OPEN` for actual finite-\(\beta\) Wilson; false in constrained pure-link gauge class)

What `BP_loc`/`(H2)` gives: a cube-chain spectral gap / covariance decay and, with `(H1)` from Cor. 166, a transfer gap on large tori plus continuum mass gap conditional on existence/nontriviality/regularity. It does **not** control traces, multiplicities, or free-energy defects:
- a spectral gap alone gives no bound on \(\sum_j e^{-T E_j}\);
- the constrained pure-link gauge theorem (3.12) realizes exact `(H2)` constants \(1,1\), exact `BP_loc(n_k,1)`, yet \(D=45\log2\), by retaining a 16-fold holonomy degeneracy invisible to local cube functions but visible to global observables;
- an extended superselection-label model realizes `BP_loc+(H2)+RP+simple vacuum+uniform gap` with \(D\to\infty\) (`COUNTEREXAMPLE`, report §4.3), by growing the excited multiplicity.

For actual finite-\(\beta\) Wilson measures, exact topological degeneracy is absent, so one must prove quantitatively that low-lying multiplicity/thermal trace is small enough. A sufficient bridge is:

> **`FB` (finite-box thermal/multiplicity bridge; not proved).** There exist admissible \(\ell_0\), \(m>0\), a shorter reference time \(t_*<\ell_0\) (or direct two-time purity bound), and uniform constants such that on the four transverse tori of \((\ell_0,2\ell_0)\), \(\mathrm{gap}\ge m\) and \(\vartheta_i(t_*)\le\Theta_i\) with the explicit report Theorem 2.2/FVC inequality (or directly \(D_N(h;\ell_0)\le2/137\) for all large \(N\)).

Under `FB`, `BP_loc`/`(H2)` plus gap on the same tori gives the FVC package and hence `E` (`PROVED`, `FVC_THEOREM` Thm. 2.2; report §4.3). The new toy shows `FB`-type input (specifically exclusion of exact holonomy degeneracy plus trace/multiplicity control) cannot be dropped. For actual SU(2), proving `(H1)+(H2)` plus `FB` would close Smith `E`; equivalently proving `E` would already supply the thermal/trace half directly.

### 4.3 What about mass-gap route's FVC versus `(H2)` intermediates?

`FVC` is a condition on the **actual Wilson transfer matrices on four spatial tori** at one physical box, with all centre-flux sectors accounted for. `(H2)` quantifies over **intermediate block-variable laws** \(\mu^{(j)}\) that are not Wilson Gibbs measures at any coupling (v7 Remark 123; `H2_COND_NORMS` §5.3). Even granting FVC on all dyadic boxes, no theorem identifies or controls the conditional variance forms of \(\mu^{(j)}\). This is the sharp reason `E/FVC ⇒ (H2)` is not a formal consequence; a proof would require a new RG/martingale estimate for the straight-path tower, not a transfer-matrix argument alone.

---

## 5. Consolidated implication/separation table

Legend: `Y` = proved (here or quoted), `C` = conditional on named bridge/input, `N_gauge` = counterexample in pure-link constrained gauge class (this report), `N_ext` = counterexample in extended label class, `N_PSTS` = counterexample in PSTS class, `?` = open for actual finite-\(\beta\) Wilson.

| Source ⇒ Target | Status | Reason / witness |
|---|---:|---|
| `E ⇔ FVC` (dyadic shift) | **Y** | `QUOTE`/`PROVED` report Thms. 2.2/2.5, report |
| `E ⇒ (B^\circ),(M^\circ)` at fixed dyadic side \(2^{11}\ell_0\) | **Y** | dyadic Lemma 10.75; report §2 |
| `(B^\circ)` along tuning + `MAC(2)` ⇒ `E` | **C** | report; missing tuning match/trajectory |
| `(H1)` Cor. 166 on diagonal β_k≤k+2 | **Y** (`QUOTE` v7 Cor.166) | Smith trajectory matching is `PROOF SKETCH WITH GAPS` (normalization) |
| `(H1)+(H2)_diag ⇒ BP(n_k,ϖ) ⇒ BP_loc` | **Y** | v7 Cor. 102 / Thm. 84(i) |
| `BP_loc` + Def.-44 limit + regularity ⇒ continuum gap | **C** | `QUOTE`/`PROVED`, Theorem A′/B2 |
| `E ⇒ (H2)_diag` or `BP_loc` (actual Wilson) | **?** | needs `RB`; no pure-link gauge counterexample |
| `(H2)_diag + BP_loc ⇒ E` (actual finite-β Wilson) | **?** | needs `FB`/thermal-multiplicity; finite-β unique vacuum essential |
| `(H2)_diag + BP_loc ⇒ E` (pure-link constrained gauge class) | **N_gauge** | Theorem 3.12: `D=45 log2`, `(C_A,C_B,Γ)=(1,1,1)`, `BP_loc(n_k,1)` |
| `(H2)+BP_loc ⇒ BP/H1` | **N_gauge / N_ext** | Theorem 3.12; global holonomy test; report §4.3 |
| `(H1)+(H2)+BP_loc ⇒ E` (pure-link gauge) | **?** | toy has `(H1)` failing; `H1` rules out the holonomy label, so this direction is not refuted |
| `BP_loc+(H2)+RP+simple vacuum+gap ⇒ E` | **N_ext** | report (4.3), growing inert multiplicity \(M_k\to\infty\) |
| `(B^\circ)/(M^\circ) ⇒ E` in PSTS | **N_PSTS** | rank-two \(Z=1+e^{-\beta n_1n_2n_3n_4}\), report §3.1 |
| Reflection positivity + unique vacuum + gap alone ⇒ cross-wall arrow | **N** | report table; `H2_RP_SPECTRAL` |

---

## 6. Checks and reproducibility

All checks are in `walls_checks.py` (pure Python stdlib, no third-party imports); output in `walls_checks.out`. They verify:
1. Threshold arithmetic: \(D_*=2/137\); \(45\log2=31.191623\ldots>D_*\) with elementary certified bound \(45\cdot(2/3)=30>2/137\); ratio \(2136.6\).
2. Exact GF(2) rank enumeration of 4D \(\mathbb Z_2\) 1-cocycles on \(T^4\) for \(L=2,3\): \(\dim Z^1=E-\operatorname{rank}d=19,84=V+3\), confirming \(|\mathcal F_{L_0}|=2^{V+3}\) and \(\dim B^1=V-1\).
3. Defect computation \(Z(S)=2^{-3V+3}\), \(Z(2S)=2^{-48V+3}\), \(D=45\log2\) for \(L_0=2,4,8,16\) (independent of \(L_0\)).
4. Dyadic geometry for \(n_0=2,L_0=8,k=1,\dots,7\): \(L_f=bL_0\ge2n_k+4b\), projected coarse support span \(L_0/2+1=5<L_0=8\), `BP_loc` exponent \(\varepsilon=(n_0/L_0)^4=1/256\).
5. 2D sanity check: flat-refinement defect \(D_2=3\log2\), matching report's exact 2D \(\mathbb Z_2\) flat-limit defect \(3\log2\).
6. Recheck of comparison witnesses: rank-two PSTS \(y=8/25\) gives \(b_3\le2.199\times10^{-4}<1/4097\), \(\log Z\le1.100\times10^{-4}<1/8192\), \(D\ge4.3008>2/137\); extended label \(q=2\) gives \(15\log2=10.397\); our gauge model gives \(45\log2=15\log8\).
7. Dyadic report arithmetic \(q_{\max}=3416/3425\), \(C_*^{-1}q_{\max}^{2048}=6.6861\times10^{-5}<1/8192\) (context only).

No numerical SU(2) data or unproved analytical claim is used as a proof step. The only new theorem is the constrained pure-link \(\mathbb Z_2\) gauge separation of §3; all implications for actual finite-\(\beta\) 4D SU(2) Wilson measures remain `OPEN` or `PROVED-CONDITIONAL` on named bridges as stated above.

---

## 7. Limitations and non-claims

1. **Not a finite-\(\beta\) Wilson Gibbs counterexample.** The weight (3.1) is a singular flat constraint on coarse block products. It does not settle `(H1)+(H2)+BP_loc ⇒ E` or any implication for actual finite-\(\beta\) 4D SU(2)/Z2 Wilson measures. Its role is to rule out purely structural proofs from gauge invariance/Haar refinement/H2/BP_loc and to identify exact topological degeneracy/multiplicity as an indispensable obstruction.
2. **No `E ⇒ H2/BP_loc` counterexample.** The pure-link constrained gauge model satisfies E-failure, not E-holding; no pure-link gauge witness with `E` true and `(H2)`/`BP_loc` false is constructed.
3. **No reflection-positivity claim for the fine refinement.** RP of coarse flat/all-sector law and of finite-\(\beta\) Wilson measures is quoted; the fine constrained refinement's RP is not used or asserted.
4. **No Clay/a candidate result claim.** `E`, `(H2)_diag`, `BP_loc` and the gap remain unproved for actual 4D SU(2) along the continuum tuning. This report delivers a new pure-link gauge separation and the exact bridge ledger isolating `RB` (for `E⇒mass-gap routeI`) and `FB`/thermal-multiplicity + unique-vacuum control (for `mass-gap routeI⇒E`).

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
