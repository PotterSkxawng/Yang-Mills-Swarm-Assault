# Compact-group forward and finite-abelian reverse wall separators

**Labels:** `QUOTE`, `PROVED`, `PROVED-CONDITIONAL`, `PROOF SKETCH WITH GAPS`, `NUMERICAL`, `COUNTEREXAMPLE`, `OPEN`.

---

## 0. Verdict at a glance

1. **Actual finite-\(\beta\) 4D SU(2) Wilson:** neither wall bridge is proved or refuted. `SC-W` (`E/FVC ⇒ (H2)`) and `FT-W` (`(H2) ⇒ E/FVC`) remain **OPEN** for actual tuned Wilson; the Clay problem remains **OPEN**. No claim below closes an actual-Wilson input.

2. **`PROVED` forward separator, extended from \(\mathbb Z_2\) to every compact group \(G\), including \(U(1)\) and \(SU(2)\).** The report/WALLS_EQ §3 layered pure-link \(\mathbb Z_2\) counterexample generalizes verbatim to any compact group with a nontrivial character. On a spatial 3-torus of side \(M=bL\), hide a Haar-random group element \(\sigma\) in the holonomy of every fibre line not hit by the side-\(b\) straight-path block map; put independent Haar \(\eta\) on block paths and iid Haar gauge factors on vertices. Then:
   - the measure is pure-link \(G\)-valued, gauge invariant, and reflection-positive in time;
   - its temporal transfer operator is rank one, so \(D=0\), \(\theta_i\equiv0\), and `E`/FVC hold exactly;
   - its block pushforward is product Haar, so `(H1)` \(BP(n_0,1)\) holds;
   - the composite split inequality forces
     \[
     C_A\ge \Bigl(1-\frac1{b^2}\Bigr)^2\frac{L}{n}
     \qquad\text{(for }b=2:\ C_A\ge\tfrac{9}{16}\tfrac{L}{n}\text{),}
     \]
     which diverges along legal diagonal towers with base aspect \(L_0/n_0\to\infty\) (e.g. \(L_{0,k}=2^k,n_0=2\)).
   Hence `E + FVC + (H1) + rank-one/RP transfer positivity` does **not** imply `(H2)_diag` even in a compact-\(SU(2)\)/\(U(1)\) pure-link gauge class (`COUNTEREXAMPLE` there; `PROVED` class theorem). It does not refute actual finite-\(\beta\) Wilson.

3. **`PROVED` reverse separator extended to every nontrivial finite abelian group of order \(q\).** Replacing \(\mathbb Z_2\) by any nontrivial finite abelian \(G\) in the report flat-coarse-refinement model gives exact `(H2)` constants \(1,1,1\), exact `BP_loc(n_k,1)`, while
   \[
   D=45\log q>2/137\qquad(q\ge2),
   \]
   with \(D\) unbounded as \(q\to\infty\) (at \(q=2\), \(45\log2=31.1916\ldots\)). Coarse `(H1)` and full `BP` still fail. Thus `(H2)_diag + BP_loc ⇏ E` in every nontrivial finite-abelian pure-link gauge class; `(H1)+(H2)_diag+BP_loc ⇒ E` is untouched and remains **OPEN**.

4. **`COUNTEREXAMPLE` to the literal `FT-W` condition as a sufficient bridge, and `PROVED` exact repaired `FT-W*`.** The literal statement in `WALLS_EQUIVALENCE` (“\(\mathrm{gap}\ge m\), \(z_i(t_*)\le\Theta<\infty\)”) omits both (i) the quantitative budget linking \(\Theta,m,\ell_0-t_*\) and (ii) control of nonzero-flux sectors. Two explicit positive-transfer spectra satisfy the literal hypotheses and violate `E`:
   - one neutral excited state at energy \(1\), \(\ell_0=2,t_*=1,m=1,\Theta=1\): \(D=3.53559\ldots\gg 2/137\);
   - one electric-flux state at energy \(1\): \(z_i(t_*)\equiv0\), full gap \(1\), zero-flux gap \(+\infty\), yet \(D=3.53559\ldots\).
   The repaired condition `FT-W*` replaces \(z_i(t_*)\) by the **total** excited trace \(\theta_i(t_*)\) and adds the sharp budget
   \[
   \sum_{i=0}^3 w_i\,2\log\!\bigl(1+\Theta_i e^{-m(\ell_0-t_*)}\bigr)\le \frac{2}{137},
   \]
   or uniformly \(\Theta e^{-m(\ell_0-t_*)}\le \eta_*:=e^{1/2055}-1\). `FT-W* ⇒ E` is `PROVED` via FVC Theorem 2.1(b)/Corollary 2.3; the budget is sharp in the abstract gap-\(m\) positive-transfer class. Actual-Wilson `FT-W*` remains **OPEN**.

5. **`SC-W`:** no new proof or quantifier error found. Theorem 2 below shows that even with compact \(G=SU(2)\), `E` does not force `(H2)` in the pure-link layered class, so any actual-Wilson proof must use finite-\(\beta\) isotropic plaquette locality, not only gauge invariance/positivity/Haar/rank-one traces.

6. **Checks:** `checks.py` / `checks.log` reproduce the character variances, all link/line counts and rational constants, legal diagonal divergences, GF(\(p\)) ranks of the 4D coboundary confirming the flat-connection count \(q^{V+3}\), the \(45\log q\) defect table, and both `FT-W` counterexamples plus the repaired threshold and a sharpness realization. All checks pass (exit 0).

---

## 1. Pinned definitions (`QUOTE`)

- **mass-gap route / `E`:** \(D_N(h;\ell_0)=16\log Z_N(\ell_0)-\log Z_N(2\ell_0)=\sum_{i=0}^3 w_i b_i\), \(w=(8,4,2,1)\), \(b_i=2\log(1+\theta_i(\ell_0))-\log(1+\theta_i(2\ell_0))\); `E` means \(D_N(h;\ell_0)\le D_*:=2/137\) for all \(N\ge K\). On the four transverse tori \(\mathbb T_i(\ell_0)\), with transfer eigenvalues \(\{1,\lambda_{e,j}\}\) and energies \(E_{e,j}\), \(z_i(t)=\sum_{j\ge1}e^{-tE_{0,j}}\) (neutral), \(\varphi_i(t)=\sum_{e\ne0}\sum_j e^{-tE_{e,j}}\) (electric flux), \(\theta_i=z_i+\varphi_i\) (total); full gap \(\Delta_i=\min(\Delta_{0,i},\Delta_{\mathrm{flux},i})\). `E ⇔ FVC` dyadically and the exact single-time envelope are `QUOTE`/`PROVED` in `FVC_THEOREM`.
- **mass-gap routeI:** `BP(n,ϖ)` is \(ϖ\operatorname{Var}(f)\le E_n(f)\) for real gauge-invariant \(f\); `BP_loc` is the cube-chain contraction of Def. 83; split \(S(n',n;C_A,C_B)\) is (1.5) of `WALLS_EQUIVALENCE`; `(H1)+(H2)_diag ⇒ BP(n_k,ϖ) ⇒ BP_loc` is `QUOTE` (v7 Cor. 102, Thm. 84(i)).
- **Literal `FT-W` (`QUOTE` WALLS_EQUIVALENCE §4):** there exist \(\ell_0,K\), \(t_*<\ell_0\), \(m>0\), \(\Theta<\infty\) such that on the four transverse tori of \((\ell_0,2\ell_0)\) for all \(N\ge K\), \(\mathrm{gap}\ge m\) and \(z_i(t_*)\le\Theta\) (or \(D_N(h;\ell_0)\le2/137\) directly).
- **`SC-W` (`QUOTE`):** along the common Smith/One-Cube tuning, at every dyadic level and intermediate law, uniform single-slice fibre bound \(\alpha_j\le C_A-m\) and Schur coefficients \(\beta_j-1,\delta_j^2=O(1/n_j)\) (or an equivalent split with bounded products). The SDPI-coefficient statement is sufficient via `SDPI_GRAM_CLOSE`; it is left unchanged here.

---

## 2. Theorem A - compact-group extension of the forward separator (`PROVED`)

### 2.1 Construction (all compact groups \(G\))

Let \(G\) be a compact group with Haar probability measure and a nontrivial irreducible character \(\chi\); put \(g=\operatorname{Re}\chi\) (or \(\chi\) if real) and \(v:=\operatorname{Var}_{\mathrm{Haar}}(g)\ge\tfrac12\) (for \(SU(2)\) fundamental, \(g=\operatorname{Tr}U\), \(v=1\); for \(U(1)\) fundamental, \(g=\cos\theta\), \(v=\tfrac12\); all that is used is \(v>0\)). Fix integers \(b\ge2\), \(L\) the coarse spatial side and \(M=bL\) the fine spatial side. Work on \(\Lambda_M^3=(\mathbb Z/M)^3\) with \(G\)-valued spatial links \(U_{x,\mu}\), \(\mu=1,2,3\). Let \(E_{\rm path}\) be the links lying on the disjoint straight block paths of the side-\(b\) block map \(c_b:\Lambda_M^3\to\Lambda_L^3\): a link \((x,\mu)\) is a path link iff its two transverse coordinates are divisible by \(b\). (Count: \(|E_{\rm path}|=3bL^3=\tfrac{1}{b^2}\cdot3M^3\); fibre links \(=|E_{\rm total}\setminus E_{\rm path}|=3M^3-3bL^3\).)

A direction-1 line with transverse coordinates \((x_2,x_3)\not\equiv(0,0)\pmod b\) is a **non-path line**; there are \(|S|=M^2-L^2=(1-b^{-2})M^2\) of them. Define the deterministic fibre field \(U^\sigma\): on each non-path direction-1 line put \(U^\sigma_{(0,x_2,x_3),1}=\sigma\) and \(I\) at all other links of that line; put \(I\) on every other fibre link. Sample independently:
\[
\sigma\sim\mathrm{Haar}_G,\qquad \eta_e\sim\mathrm{Haar}_G\ (e\in E_{\rm path}),\qquad g_v\sim\mathrm{Haar}_G\ (v\in\Lambda_M^3),
\]
and set
\[
U_e=\begin{cases}
\eta_e\,g_{v(e)}g_{v(e)+e_\mu}^{-1}, & e\in E_{\rm path},\\[1mm]
U^\sigma_e\,g_{v(e)}g_{v(e)+e_\mu}^{-1}, & e\in E_{\rm fib}.
\end{cases}
\]
Let \(\mu_{\rm sp}\) be the law (a probability measure on \(G\)-links).

### 2.2 Lemma A1 - gauge invariance, product-Haar pushforward, hidden holonomy (`PROVED`)

1. **Gauge invariance:** under \(U_e\mapsto\varphi_{v(e)}U_e\varphi_{v(e)+e_\mu}^{-1}\) the law is unchanged after relabelling \(g_v\mapsto\varphi_v g_v\), which preserves iid Haar.
2. **Coarse pushforward:** on each block path the \(g\)-factors telescope, \(\prod_{j=0}^{b-1}U_{e_j}=\eta_{e_0}\cdots\eta_{e_{b-1}}\,g_{v_0}g_{v_b}^{-1}\). Products of independent Haar \(\eta\)'s are Haar; disjoint paths give independent coarse links. Hence \((c_b)_*\mu_{\rm sp}=\lambda_L^G\), product Haar on \(\Lambda_L^3\).
3. **Hidden fibre variable:** for every non-path direction-1 line at transverse \(y=(x_2,x_3)\), the line product telescopes to
   \[
   P_y=\prod_{x_1=0}^{M-1}U_{(x_1,x_2,x_3),1}=g_{(0,x_2,x_3)}\,\sigma\,g_{(0,x_2,x_3)}^{-1}.
   \]
   Since \(\chi\) is conjugation invariant, \(g_y:=\operatorname{Re}\chi(P_y)=g(\sigma)=:X\) for all \(y\in S'=\{(0,y_2,y_3):(y_2,y_3)\not\equiv(0,0)\bmod b\}\). Therefore for
   \[
   f(U):=\frac1{|S'|}\sum_{y\in S'}g_y(U)
   \]
   one has \(f=g(\sigma)\), \(\operatorname{Var}_\mu(f)=v\), and \(E_\mu[f\mid c_b]=E_{\rm Haar}[g]=0\) because \(\sigma\) is independent of \((\eta,g)\). In particular \(\mu(\operatorname{Var}(f\mid c_b))=\operatorname{Var}(f)=v\).

### 2.3 Lemma A2 - conditional-variance averaging bound (`PROVED`)

Let \(n'=bn\) be the fine cube side (coarse cube side \(n\)), and \(P_x\) condition on links outside the 3D cube \(V_x\) of side \(n'\). If the line through \(y\in S'\) does not meet \(V_x\) transversely, \(P_xg_y=g_y\). At most \(n'^2\) lines of \(S'\) meet the transverse footprint of \(V_x\). For each such line, as \(P_x\) is an orthogonal projection and \(\mathbb E g_y=0\),
\[
\|g_y-P_xg_y\|_2\le \|g_y\|_2=\sqrt v.
\]
Thus
\[
\|f-P_xf\|_2\le \frac{n'^2}{|S'|}\sqrt v,\qquad
E'_{n'}(f):=\frac1{n'^3}\sum_{x\in\Lambda_M^3}\|f-P_xf\|_2^2
\le \frac{M^3\,n'\,v}{|S'|^2}.
\]
Using \(|S'|^2=(1-b^{-2})^2M^4=((b^2-1)^2/b^4)M^4\) and \(n'/M=n/L\):
\[
\frac{E'_{n'}(f)}{\operatorname{Var}(f)}
\le \frac{b^4}{(b^2-1)^2}\,\frac{n}{L}
=:c_b\,\frac{n}{L},
\qquad\text{equivalently}\qquad
\frac{1}{c_b}=\Bigl(1-\frac1{b^2}\Bigr)^2.
\]
For \(b=2\): \(E'_{n'}(f)/\operatorname{Var}(f)\le\tfrac{16}{9}\tfrac{n}{L}\), so the split inequality \(S(bn,n;C_A,C_B)\) for \((\mu_{\rm sp},c_b)\) forces
\[
C_A\ge \frac{9}{16}\frac{L}{n}.
\]
(Proof: the split inequality applied to \(f\) has first term \(\operatorname{Var}(f)/C_A=v/C_A\), second term \(E^c_n(F_f)=0\) since \(F_f=E[f\mid c_b]=0\), and right side \(E'_{n'}(f)\le c_b v\,n/L\).)

### 2.4 Theorem A - 4D layered model (`PROVED`; `COUNTEREXAMPLE` in the constrained compact-group pure-link class)

Let \(T\ge1\) and define on the 4D torus with spatial side \(M=bL\) and time length \(T\)
\[
\mu_{4D}=\Bigl(\bigotimes_{t=0}^{T-1}\mu_{\rm sp}^{(t)}\Bigr)\otimes \mathrm{Haar}_{\rm temporal},
\]
where the spatial links at each time slice are independent copies of \(\mu_{\rm sp}\) and the temporal links are iid Haar. Then:

- **Pure-link, gauge invariant, reflection positive:** all links take values in \(G\); gauge invariance follows slicewise plus temporal Haar; product-over-time slicing gives reflection positivity across every time plane.
- **Rank-one transfer / `E` and FVC exact:** the temporal transfer operator is \(T\phi=\int\phi\,d\mu_{\rm sp}\) (rank one, \(T^2=T\), \(\operatorname{Tr}T=\operatorname{Tr}T^2=1\)); all excited eigenvalues vanish, \(\theta_i(t)\equiv0\), \(b_i\equiv0\), and \(D=0\le2/137\) on every torus and every box. Thus `E` and FVC hold exactly.
- **Coarse `(H1)`:** \((c_b)_*\mu_{4D}\) is product Haar on the coarse 4D torus (Lemma A1(2), temporal Haar), which satisfies \(BP(n_0,1)\) (`QUOTE` v7 Prop. 103(i)/Thm. 110).
- **Failure of split and `(H2)_diag`:** take \(f_4(U)=f(U_{\upharpoonright x_0=1})\) on the time slice \(1\) (not divisible by \(b\), so \(c_b\) is independent of it; for \(b=2\) this is the odd slice of WALLS_EQUIVALENCE §2.3). Then \(E[f_4\mid c_b]=0\), \(\mu_{4D}(\operatorname{Var}(f_4\mid c_b))=v\), \(E^{c_b}_n(F_{f_4})=0\), and exactly \(n'\) time translates of a 4D cube meet slice \(1\), so
  \[
  E'^{4D}_{n'}(f_4)=E'^{3D}_{n'}(f)\le c_b\,v\,\frac{n}{L}.
  \]
  Hence any composite split for the side-\(b\) map on the 4D torus satisfies
  \[
  \boxed{\ C_A\ge \Bigl(1-\frac1{b^2}\Bigr)^2\frac{L}{n}.\ }
  \tag{A.1}
  \]
  For \(b=2\), on a dyadic tower with level-0 base sides \(L_0,n_0\) and fine side \(L_k=2^kL_0\), cube \(n_k=2^kn_0\), applying the \(b=2\) spatial-slice construction on the level-\(k\) torus and the top side-2 map to level \(k-1\) gives \(C_A\ge\tfrac{9}{16}\tfrac{L_{k-1}}{n_{k-1}}=\tfrac{9}{16}\tfrac{L_0}{n_0}\). Along the legal diagonal family \(L_{0,k}=2^k\) (even, \(L_{0,k}\ge2n_0+4\), and \(\log L_{0,k}<2^k/(17k)\) so Cor. 166 applies), this lower bound is \(\tfrac{9}{16}2^{k-1}\to\infty\), so no uniform finite \(C_A\) can hold and `(H2)_diag` fails in this class. For general \(b=2^k\) the same composite inequality diverges along \(L_{0,k}\to\infty\).

**Consequence.** For every compact group \(G\) with a nontrivial character - in particular \(G=U(1)\) and \(G=SU(2)\) - the constrained compact-group pure-link class contains a reflection-positive, rank-one-transfer, gauge-invariant law with `E`, FVC and `(H1)` true and `(H2)_diag` false. Thus `E/FVC +(H1) + RP/rank-one transfer ⇒ (H2)_diag` is **false structurally** in that class. The witness is singular/constrained (no temporal plaquettes; fibre-flat constraint on non-path lines), not a finite-\(\beta\) isotropic Wilson Gibbs measure; actual-Wilson `E ⇒ (H2)` remains **OPEN**.

---

## 3. Theorem B - finite-abelian extension of the reverse separator (`PROVED`)

Let \(G\) be any nontrivial finite abelian group of order \(q\ge2\) (Haar = uniform counting), coarse torus \(\Lambda_L^4\) with \(V=L^4\), \(L\ge2n_0+4\), \(b=2^k\), fine torus \(\Lambda_{bL}^4\), and
\[
W(U)=\mathbf 1\{c_b(U)\text{ is a flat }G\text{-connection on }\Lambda_L^4\},\qquad
d\mu(U)=W(U)\,dU_{\rm Haar}/Z_0.
\]

1. **Flat count and defect (`PROVED`).** Flat \(G\)-connections on \(\mathbb T^4\) are closed 1-cochains:
   \[
   |\mathcal F_L|=|\ker(d:C^1\to C^2)|=|B^1|\,|H^1(\mathbb T^4;G)|
   =q^{V-1}\cdot q^4=q^{V+3}.
   \]
   Fine block products are independent uniform, so
   \[
   Z(S)=Z_0=\frac{|\mathcal F_L|}{q^{4V}}=q^{-3V+3},\qquad
   Z(2S)=q^{-3(16V)+3}=q^{-48V+3},
   \]
   \[
   D=16\log Z(S)-\log Z(2S)
   =[16(-3V+3)-(-48V+3)]\log q=45\log q.
   \]
   Since \(45\log q\ge45\log2=31.1916\ldots\gg2/137\), `E` fails for every \(q\ge2\) and every \(L,b,k\), and \(D\) is unbounded in \(q\).
2. **`(H2)` exact (`QUOTE` v7 Thm. 110 + `PROVED`).** Each dyadic step is a uniform Haar refinement of the previous coarse law; v7 Theorem 110 gives \(E^{(j)}_{n_j}(f)\ge\mu^{(j)}(\operatorname{Var}(f\mid c_j))+E^{c_j}_{n_{j-1}}(F_f)\), so every step satisfies \(S(n_j,n_{j-1};1,1)\); \((C_A,C_B,\Gamma)=(1,1,1)\).
3. **`BP_loc(n_k,1)` (`PROVED`).** The coarse flat law has a \(G^4\) holonomy label \(h\); every cube on the fine torus projects to a contractible coarse region and its complement contains noncontractible coarse loops in all four directions, so \(h\) is measurable outside every cube. On \(\mathcal V_0=\{g:E[g\mid h]=0\ \forall h\}\), \(K\) is invariant, \(F_g=E[g\mid c_b]=0\), and the split gives \(E'_{n_k}(g)\ge\operatorname{Var}(g)\); hence \(\|K^t g\|_2\le(1-\varepsilon)^t\|g\|_2\) with \(\varepsilon=(n_k/L_f)^4=(n_0/L_0)^4\). Every zero-mean local gauge-invariant \(f\) lies in \(\mathcal V_0\) (contractible coarse projection, flat connections pure gauge conditional on \(h\)), so `BP_loc` holds.
4. **Full `BP` and `(H1)` fail (`PROVED`).** A nontrivial holonomy character \(\chi_h\) is measurable from the complement of every cube, so \(E_{n_k}(\chi_h)=0<\operatorname{Var}(\chi_h)=1\); full `BP` fails. The same test on the coarse flat law shows coarse `(H1)` \(BP(n_0,\varpi_0)\) fails for every \(\varpi_0>0\).

**Consequence.** For every nontrivial finite abelian \(G\) (order \(q\ge2\)), `(H2)_diag` holds exactly at every dyadic step with constants \(1,1,1\), `BP_loc(n_k,1)` holds, yet `E` fails with \(D=45\log q\). This sharpens report/WALLS_BRIDGE_ATTACK's \(\mathbb Z_2\) witness (\(q=2\)) to arbitrary finite abelian gauge groups with unbounded defect. It still has `(H1)` failing and is singular/constrained, so it does **not** refute `(H1)+(H2)_diag+BP_loc ⇒ E` nor any actual finite-\(\beta\) Wilson implication; that direction remains **OPEN**.

---

## 4. Literal `FT-W` is insufficient; exact repaired `FT-W*` (`COUNTEREXAMPLE` + `PROVED`)

### 4.1 Two exact counterexamples to the literal `FT-W ⇒ E` implication

The literal `FT-W` condition in `WALLS_EQUIVALENCE` §4 has no quantitative budget relating \(\Theta,m,\ell_0-t_*\), and uses the zero-flux trace \(z_i(t_*)\) rather than the total trace \(\theta_i(t_*)\) or a flux-sector bound. Both omissions are fatal already in the positive-transfer-spectrum class of `FVC_THEOREM` Theorem 2.1 (simple Perron eigenvalue \(1\), positive self-adjoint transfer on each torus; physical time units chosen so that \(a_N\mid1\)).

- **Counterexample A (missing budget).** On each of the four tori take spectrum \(\{1,e^{-m}\}\) with a single neutral excited state of energy \(m=1\). Set \(\ell_0=2\), \(t_*=1\), \(\Theta=1\). Then the full gap is \(1\ge m\), \(z_i(t_*)=e^{-1}=0.3679\le\Theta\) (and \(\Theta\) is finite), yet
  \[
  \theta_i(\ell_0)=e^{-2},\quad \theta_i(2\ell_0)=e^{-4},\quad
  b_i=2\log(1+e^{-2})-\log(1+e^{-4})=0.235706\ldots,
  \]
  \[
  D=15b_i=3.535591\ldots>D_*=\frac{2}{137}=0.014599\ldots.
  \]
  Equivalently the required budget fails: \(30\log(1+e^{-1})=9.3979\ldots>D_*\). Literal `FT-W` holds with \(m=1,\Theta=1\) but `E` fails.
- **Counterexample B (uncontrolled flux multiplicity).** On each torus take spectrum \(\{1\}\) with one excited eigenvalue in a **nonzero electric-flux** sector \(e\ne0\) at energy \(m=1\), and no neutral excited states. Then \(z_i(t)\equiv0\) for all \(t\), so \(z_i(t_*)\le\Theta\) holds with \(\Theta=0\) (or any \(\Theta\ge0\)); the full gap is \(1\ge m\); the zero-flux gap is \(+\infty\). Yet \(\theta_i(\ell_0)=e^{-2}\), \(\theta_i(2\ell_0)=e^{-4}\), so the same \(D=3.535591\ldots>D_*\). This defeats literal `FT-W` even if \(\Theta=0\) and even if the neutral trace is budgeted; nonzero-flux sectors must be bounded (flux trace/multiplicity + flux gap, or twist ratio) unless the total trace is used.

**Scope.** These are exact counterexamples to `FT-W` (as written) implying `E` over the abstract positive-transfer class; they do not assert that an actual Wilson transfer operator realizes them. They show the literal bridge condition is formally insufficient and must be corrected before any actual-Wilson proof of `FT-W` can close `H2 ⇒ E`.

### 4.2 Repaired bridge condition `FT-W*` and proof (`PROVED`)

> **`FT-W*` (corrected thermal/multiplicity trace bridge).** There exist \(\ell_0\in2M_{\rm B}\mathbb N\), \(K\), \(t_*\in a_N\mathbb Z\cap[0,\ell_0)\) (for all \(N\ge K\); allow \(t_*=\ell_0\) with the same formulas), \(m>0\), and numbers \(\Theta_i\ge0\) such that for all \(N\ge K\) and all four transverse tori \(i=0,\dots,3\):
> \[
> \Delta_i\ge m,\qquad \theta_i(t_*)\le\Theta_i,\qquad
> \sum_{i=0}^3 w_i\,2\log\!\bigl(1+\Theta_i e^{-m(\ell_0-t_*)}\bigr)\le \frac{2}{137}.
> \]
> Uniform form: \(\theta_i(t_*)\le\Theta\) for all \(i\) and
> \[
> \Theta\,e^{-m(\ell_0-t_*)}\le\eta_*:=e^{1/2055}-1
> \quad\Longleftrightarrow\quad
> m(\ell_0-t_*)\ge\log\Theta+\log C_{\rm opt},\quad C_{\rm opt}=\frac1{\eta_*}=2054.50004055\ldots
> \]
> (for \(\Theta=1\), \(m(\ell_0-t_*)\ge7.627787808\ldots\)).

**Proof (`PROVED`, using quoted `FVC_THEOREM`).** Every excited state (neutral or flux) has energy \(E\ge m\), so for each \(i\)
\[
\theta_i(\ell_0)=\sum_{e,j}e^{-\ell_0E_{e,j}}
=\sum_{e,j}e^{-(\ell_0-t_*)E_{e,j}}e^{-t_*E_{e,j}}
\le e^{-m(\ell_0-t_*)}\theta_i(t_*)\le X_i:=\Theta_i e^{-m(\ell_0-t_*)}.
\]
Then `FVC_THEOREM` Theorem 2.1(b) (single-time envelope) with \(\theta_i(\ell_0)\le X_i\) and \(\sum_i w_i2\log(1+X_i)\le D_*\) implies `E` on \(\ell_0\). The uniform form is the equivalence \(30\log(1+X)\le2/137\iff X\le e^{1/2055}-1=\eta_*\) and matches Corollary 2.3. If one prefers zero-flux traces separately, the exact flux-split version is `FVC_THEOREM` Theorem 2.2: (G0) \(\Delta_{0,i}\ge m\), (T0) \(z_i(t_0)\le\Theta_i\), and either (F0) \(\Delta_{\mathrm{flux},i}\ge\Delta\) with \(\varphi_i(t_f)\le\Phi_i\) (or direct flux trace bound), or the twist-ratio bound \(r_i(k)\ge1-\delta_i\), together with the explicit budget (2.8) of `FVC_THEOREM`; both flux trace and gap (or twist) are needed as Counterexample B shows.

**Sharpness (`PROVED` in the abstract positive-transfer class).** The budget in `FT-W*` cannot be weakened. Given any \(X_i\) with \(\sum_iw_i2\log(1+X_i)>D_*\) and any \(m>0\), choose \(t_*<\ell_0\), and on each torus put \(N_i\) states at energy \(m_N=\ell_0^{-1}\log(N_i/X_i)\) (so \(m_N\ge m\) for large \(N_i\)); then \(\theta_i(t_*)=N_i e^{-m_N t_*}=X_i e^{m_N(\ell_0-t_*)}\), \(\theta_i(\ell_0)=X_i\), \(\theta_i(2\ell_0)=X_i^2/N_i\to0\), hence \(b_i\to2\log(1+X_i)\) and \(D\to\sum_iw_i2\log(1+X_i)>D_*\). Our numeric check realizes the violating regime with \(m=1,\ell_0=20,t_*=19,\Theta=1,N=\lfloor e^{19}\rfloor\): \(\theta_i(t_*)\le1\), gap \(1\), \(D=9.39785057\ldots>D_*\), approaching the exact boundary \(30\log(1+e^{-1})\). Thus `FT-W*` is the exact sharp trace-multiplicity condition of this type; proving it (or its flux-split form) for actual tuned Wilson remains **OPEN**.

---

## 5. Bridge ledger after report

| Statement | Status | Witness / reason |
|---|---|---|
| `E ⇔ FVC` dyadic; exact single-time envelope | `QUOTE`/`PROVED` | `FVC_THEOREM` Thm. 2.1/2.2/2.5 |
| `E/FVC + (H1) + RP/rank-one transfer ⇒ (H2)_diag` in pure-link compact-\(G\) class, \(G=U(1),SU(2)\), any compact \(G\) | `COUNTEREXAMPLE` in class (`PROVED` Thm. A) | layered fibre-holonomy construction; \(C_A\ge(1-b^{-2})^2L/n\to\infty\) |
| `(H2)_diag + BP_loc ⇒ E` in pure-link finite-abelian \(G\) class, any order \(q\ge2\) | `COUNTEREXAMPLE` in class (`PROVED` Thm. B) | flat coarse refinement; \((C_A,C_B,\Gamma)=(1,1,1)\), \(BP_{\rm loc}(n_k,1)\), \(D=45\log q\) |
| `(H1)+(H2)_diag+BP_loc ⇒ E` in pure-link gauge class | **OPEN** | Thm. B still has `(H1)` failing; no new witness |
| Literal `FT-W ⇒ E` (gap\(\ge m\), \(z_i(t_*)\le\Theta<\infty\)) | `COUNTEREXAMPLE` (abstract positive-transfer class) | Counterexamples A (missing budget), B (flux sector) |
| Repaired `FT-W* ⇒ E` | `PROVED` (from quoted FVC Thm. 2.1(b)/Cor. 2.3) | total trace \(\theta_i(t_*)\) + exact weighted budget; sharp |
| Actual-Wilson `(H2)+BP_loc+FT-W* ⇒ E` | `PROVED-CONDITIONAL` on actual-Wilson `FT-W*` (and `(H2)`/`BP_loc` on same tower) | bridge target is now the precise `FT-W*`; actual Wilson proof **OPEN** |
| Actual-Wilson `E/SC-W ⇒ (H2)` | **OPEN** | Thm. A only rules out structural/constrained proofs |
| Actual-Wilson `(H2) ⇒ E` | **OPEN** | needs actual-Wilson `FT-W*` (trace/multiplicity/unique-vacuum control) |
| Clay mass gap | **OPEN** | no actual-Wilson input closed |

**Bottom line for Opening 32.** The primary breach attempt yields two sharp class-level separators and an exact repair of the forward-looking bridge statement: `FT-W` as written is not sufficient (two explicit spectral obstructions), while `FT-W*` is sufficient and sharp; `SC-W` remains a genuine open Wilson-specific estimate, and the forward separator now covers compact \(SU(2)\)/\(U(1)\) pure-link classes, showing transfer positivity/Haar/gauge invariance can never be enough.

---

## 6. Reproducibility (`checks.py`, `checks.log`)

Run `python3 checks.py > checks.log` (Python 3.9 stdlib only; exit 0, all `PASS`). It verifies:
1. FVC constants to 50+ digits: \(D_*=2/137\), \(\eta_*=e^{1/2055}-1=0.0004867364226148\ldots\), \(C_{\rm opt}=2054.50004055\ldots\), \(\log C_{\rm opt}=7.62778780806\ldots\), roots \(t_i\) of \(f(t)=D_*/w_i\), and \(\sum_iw_if(t_i)=4D_*\).
2. Character variances by quadrature: \(U(1)\) \(v=1/2\); \(SU(2)\) fundamental \(v=1\).
3. Lemma A counts/coefficients for \(b=2,4,8\): path links \(3bL^3\), fibre links, \(|S|=(1-b^{-2})M^2\), \(c_b=b^4/(b^2-1)^2\), reciprocal lower-bound constants \((1-b^{-2})^2\) (\(b=2:16/9\) and \(9/16\)), sample bounds, legal diagonal sequences \(L_{0,k}=2^k\) up to \(k=64\) with \(C_A\ge9L_0/32\to\infty\), and top-step identity \(n_k/M=n_0/L_0\).
4. Exact GF(\(p\)) rank computations of the 4D coboundary \(d^1\): \(L=2\), \(p=2,3,5\) give rank \(45\), \(\dim\ker=19=V+3\); \(L=3,p=2\) gives rank \(240\), \(\dim\ker=84=V+3\). Defect table \(D(q)=45\log q\) for \(q=2,\dots,100\), all \(>D_*\); `BP_loc` exponent \(\varepsilon=(2/8)^4=1/256\).
5. Counterexamples A and B: \(D=3.5355914125\ldots>D_*\); budgets \(30\log(1+e^{-1})=9.3979\ldots>D_*\); repaired threshold checks at \(m\tau=1,2,5,8,\log C_{\rm opt}+0.1\); sharpness realization \(N=\lfloor e^{19}\rfloor\) with gap \(1\), \(\theta(t_*)\le1\), \(D=9.39785057\ldots>D_*\) approaching the boundary.

---

## 7. Limitations and non-claims

1. **No actual-Wilson bridge and no Clay claim.** Theorems A and B are theorems/counterexamples in constrained pure-link gauge classes (layered singular/fibre-flat or flat-refined); they do not refute `E ⇒ (H2)` or `(H2)+BP_loc ⇒ E` for actual finite-\(\beta\) isotropic 4D SU(2) Wilson measures. Both actual-Wilson directions remain **OPEN**.
2. **Theorem A does not assert `BP_loc` failure** (its witness concerns the composite/dyadic split `(H2)_diag`); `BP_loc` failure in a compact U(1) layered class is quoted from WALLS_EQ §4. Theorem B retains `(H1)` failure, so `(H1)+(H2)_diag+BP_loc ⇒ E` remains open.
3. **`FT-W` counterexamples are abstract positive-transfer spectra**, not actual Wilson operators; they prove the literal condition lacks required quantifiers/bounds. `FT-W* ⇒ E` uses the quoted FVC theorem; its actual-Wilson verification (`FT-W*` for tuned SU(2)) is the open dynamical problem and is not claimed.
4. **No top-tier/a breakthrough.** New content is the compact-group forward separator, finite-abelian reverse separator with unbounded defect, and the sharp correction `FT-W → FT-W*`; no item closes a wall for actual Wilson.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
